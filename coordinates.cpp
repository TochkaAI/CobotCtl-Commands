#include "coordinates.h"
#include "pproto/commands/pool.h"

namespace pproto {
namespace command {

REGISTRY_PPROTO_COMMAND(Coordinates, "fcaca1f1-e59a-40e4-bbe5-e34cddad656b", SINGLPROC)

} // namespace command

namespace data {

void Coordinates::toRaw(bserial::DataStream& stream) const
{
    B_SERIALIZE_V1
    stream << globalPose;
    stream << localExists;

    if (localExists)
        stream << localPose;

    stream << time;
    B_SERIALIZE_RETURN
}

void Coordinates::fromRaw(const bserial::RawVector& vect)
{
    B_DESERIALIZE_V1(vect)
    stream >> globalPose;
    stream >> localExists;

    if (localExists)
        stream >> localPose;

    stream >> time;
    B_DESERIALIZE_END
}

} // namespace data
} // namespace pproto
