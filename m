From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] client-ip-echo: 0.1.0.1 -> 0.1.0.3
Date: Thu, 08 Nov 2018 12:01:27 +0000
Message-ID: <49893.c436971347@nixpkgs.nixlore.dev>
In-Reply-To: <49893@nixpkgs.nixlore.dev>
References: <49893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49893#issuecomment-436971347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49893&attempt_id=8a1c9343-a105-4e2b-a304-65dd2b0e3ff4)

Attempted: client-ip-echo

Partial log (click to expand)
```
shrinking /nix/store/2nvnnrjicsasqrxrss94igvzdajrr548-client-ip-echo-0.1.0.3/bin/client-ip-echo
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nvnnrjicsasqrxrss94igvzdajrr548-client-ip-echo-0.1.0.3/bin
patching script interpreter paths in /nix/store/2nvnnrjicsasqrxrss94igvzdajrr548-client-ip-echo-0.1.0.3
checking for references to /build in /nix/store/2nvnnrjicsasqrxrss94igvzdajrr548-client-ip-echo-0.1.0.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/d2m25l0m46f5a0414ml7hs3za14pa7aa-client-ip-echo-0.1.0.3-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d2m25l0m46f5a0414ml7hs3za14pa7aa-client-ip-echo-0.1.0.3-doc
checking for references to /build in /nix/store/d2m25l0m46f5a0414ml7hs3za14pa7aa-client-ip-echo-0.1.0.3-doc...
/nix/store/2nvnnrjicsasqrxrss94igvzdajrr548-client-ip-echo-0.1.0.3
```
