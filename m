From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Sat, 21 Apr 2018 19:41:06 +0000
Message-ID: <39095.c383324571@nixpkgs.nixlore.dev>
In-Reply-To: <39095@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#issuecomment-383324571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39095&attempt_id=ac76bcc9-c0f4-4de5-8238-230ea935d9ee)

Attempted: visualvm

Partial log (click to expand)
```
shrinking /nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4/profiler/lib/deployed/jdk16/solaris-i386/libprofilerinterface.so
shrinking /nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4/profiler/lib/deployed/jdk16/solaris-sparc/libprofilerinterface.so
shrinking /nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4/profiler/lib/deployed/jdk16/solaris-sparcv9/libprofilerinterface.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4/bin
patching script interpreter paths in /nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4
/nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4/bin/.visualvm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4/platform/lib/nbexec: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4...
/nix/store/6pglmdcv08f0ns0c8y8zdpnsl3r2av5s-visualvm-1.4
```
