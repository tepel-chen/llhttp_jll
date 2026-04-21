module llhttp_jll

using Artifacts

export libllhttp, llhttp_version

const llhttp_version = v"9.3.1"
const _libllhttp = Ref{Union{Nothing,String}}(nothing)

"""
    libllhttp()

Return the resolved absolute path for `libllhttp` from the `libllhttp`
artifact.
"""
function libllhttp()
    cached = _libllhttp[]
    cached !== nothing && return cached

    artifact_dir = artifact"libllhttp"
    for relpath in (
        "lib/libllhttp.so.9.3",
        "lib/libllhttp.so",
        "lib/libllhttp",
        "libllhttp.so.9.3",
        "libllhttp.so",
        "libllhttp",
    )
        path = joinpath(artifact_dir, relpath)
        isfile(path) && return (_libllhttp[] = path)
    end

    throw(ArgumentError("libllhttp artifact is installed but no shared library was found"))
end

end
