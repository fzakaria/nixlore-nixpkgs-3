From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Sat, 24 Mar 2018 20:58:16 +0000
Message-ID: <37608.c375924461@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#issuecomment-375924461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37608&attempt_id=fa407d85-3925-45d7-8ba4-746e160d13bf)

Attempted: bazel

Partial log (click to expand)
```
    [Sched] Linking external/com_google_protobuf/js_embed [for host]
Target //src:bazel failed to build
[32m[1,179 / 1,914][0m no action
[32mINFO: [0mElapsed time: 622.827s, Critical Path: 173.37s
[32m[1,179 / 1,914][0m no action
[31m[1mFAILED:[0m Build did NOT complete successfully
[0m
ERROR: Could not build Bazel
builder for '/nix/store/nwzhb2hkqacflb2jw23f61c4a51539r8-bazel-0.10.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/nwzhb2hkqacflb2jw23f61c4a51539r8-bazel-0.10.1.drv' failed
```
