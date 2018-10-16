From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.7.1 -> 1.7.2
Date: Tue, 16 Oct 2018 18:08:46 +0000
Message-ID: <48582.c430339871@nixpkgs.nixlore.dev>
In-Reply-To: <48582@nixpkgs.nixlore.dev>
References: <48582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48582#issuecomment-430339871
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48582&attempt_id=b6c42d10-fb13-4a6f-af62-ccb5a769ca98)

Attempted: radare2-cutter

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c3rarlbspamrz6s22kcizlij1s835b9q-radare2-cutter-1.7.2
shrinking /nix/store/c3rarlbspamrz6s22kcizlij1s835b9q-radare2-cutter-1.7.2/bin/Cutter
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c3rarlbspamrz6s22kcizlij1s835b9q-radare2-cutter-1.7.2/bin
patching script interpreter paths in /nix/store/c3rarlbspamrz6s22kcizlij1s835b9q-radare2-cutter-1.7.2
checking for references to /build in /nix/store/c3rarlbspamrz6s22kcizlij1s835b9q-radare2-cutter-1.7.2...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/c3rarlbspamrz6s22kcizlij1s835b9q-radare2-cutter-1.7.2
```
