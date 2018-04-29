From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: skia patch appears to be still needed with 66 on aarch64
Date: Sun, 29 Apr 2018 01:27:18 +0000
Message-ID: <39633.c385218182@nixpkgs.nixlore.dev>
In-Reply-To: <39633@nixpkgs.nixlore.dev>
References: <39633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39633#issuecomment-385218182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39633&attempt_id=bb7e5a23-e773-4eb7-bf38-256241342fc9)

Attempted: chromium

Partial log (click to expand)
```
[11456/32000] CXX obj/components/policy/proto/proto_internal/chrome_extension_policy.pb.o
[11457/32000] CXX obj/components/crash/core/browser/browser/crashes_ui_util.o
[11458/32000] ACTION //chrome/browser/resources/safe_browsing:make_file_types_protobuf(//build/toolchain/linux:arm64)
[11459/32000] STAMP obj/chrome/browser/resources/safe_browsing/make_file_types_protobuf.stamp
[11460/32000] CXX obj/components/sync/protocol/protocol/arc_package_specifics.pb.o
[11461/32000] CXX obj/components/sync/protocol/protocol/app_list_specifics.pb.o
[11462/32000] CXX obj/components/sync/protocol/protocol/user_event_specifics.pb.o
building of '/nix/store/hn3f07ksrw5hcp7dwdynws1s4ymjj77d-chromium-66.0.3359.117.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/xwhxggc84hsbx75ykzn6k0b4vsx6ajnx-chromium-66.0.3359.117.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xwhxggc84hsbx75ykzn6k0b4vsx6ajnx-chromium-66.0.3359.117.drv' failed
```
