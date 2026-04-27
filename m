From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 27 Apr 2026 08:37:59 +0000
Message-ID: <513841.c4325450806@nixpkgs.nixlore.dev>
In-Reply-To: <513841@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#issuecomment-4325450806
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260427083759.VFctgIdLgCq9D_S29u-mF5dIBQqZVceYGt0gvVQQxKU@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513841`
Commit: [`f14aeddb7a0ab0b19cdcbced2ca840f0de578ca8`](https://github.com/NixOS/nixpkgs/commit/f14aeddb7a0ab0b19cdcbced2ca840f0de578ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f14aeddb7a0ab0b19cdcbced2ca840f0de578ca8..pull/513841/head))
Merge: [`1e1c06863f2ed0bbdee984cda3052f843b36743b`](https://github.com/NixOS/nixpkgs/commit/1e1c06863f2ed0bbdee984cda3052f843b36743b)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/24983900837

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- fastflowlm
- tokenizers-cpp
- xrt

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fastflowlm
- xrt

  :white_check_mark: 1 package built:

- tokenizers-cpp

---

Error logs: `aarch64-linux`

xrt
<pre>  does not exist.

CMake Error at runtime_src/xdp/profile/plugin/device_offload/hw_emu/CMakeLists.txt:24 (add_dependencies):
  The dependency target &quot;xrt_hwemu&quot; of target
  &quot;xdp_hw_emu_device_offload_plugin&quot; does not exist.

-- Generating done (0.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    PROTOC_EXE
    Protobuf_PROTOC_EXE
    XRT_NATIVE_BUILD
    XRT_SKIP_SUBMODULE_UPDATE

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tokenizers-cpp

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tokenizers-cpp
