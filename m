From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.40.0 -> 0.45.0
Date: Tue, 19 Jun 2018 21:54:54 +0000
Message-ID: <42279.c398558954@nixpkgs.nixlore.dev>
In-Reply-To: <42279@nixpkgs.nixlore.dev>
References: <42279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42279#issuecomment-398558954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42279&attempt_id=e50d107a-7db7-4c5e-bdf6-77f79531f8ac)

Attempted: cutecom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/60h361c3wp2yi7l11zkggvak3shl7lpz-cutecom-0.45.0
shrinking /nix/store/60h361c3wp2yi7l11zkggvak3shl7lpz-cutecom-0.45.0/bin/cutecom
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/60h361c3wp2yi7l11zkggvak3shl7lpz-cutecom-0.45.0/bin
patching script interpreter paths in /nix/store/60h361c3wp2yi7l11zkggvak3shl7lpz-cutecom-0.45.0
checking for references to /build in /nix/store/60h361c3wp2yi7l11zkggvak3shl7lpz-cutecom-0.45.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/60h361c3wp2yi7l11zkggvak3shl7lpz-cutecom-0.45.0
```
