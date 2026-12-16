//TEST:LANG_SERVER(null-config-response, filecheck=CHECK):

#include "lspWorkspaceInclude.slang"

void useDependency()
{
//COMPLETE:8,8
    get
//RANGE_FORMAT
//DISABLE_WORKSPACE_SEARCH
//COMPLETE:8,8
//NULL_CONFIG_RESPONSE
//COMPLETE:8,8
}

// The client answers `null` for every setting, which selects each setting's default: the server
// searches every workspace directory, so the include resolves without being opened, and range
// formatting stays on.
// CHECK: getWorkspaceIncludedValue
// CHECK: range formatting: enabled
// CHECK: searchInAllWorkspaceDirectories: false
// CHECK-NOT: getWorkspaceIncludedValue
// CHECK: null configuration response
// CHECK: getWorkspaceIncludedValue
