From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeeyes: 2.0.2 -> 2.0.5
Date: Fri, 20 Apr 2018 06:27:09 +0000
Message-ID: <39190.c382992911@nixpkgs.nixlore.dev>
In-Reply-To: <39190@nixpkgs.nixlore.dev>
References: <39190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39190#issuecomment-382992911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39190&attempt_id=69cbf66f-3cb6-414a-b4e3-8dad5b7be7ab)

Attempted: safeeyes

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5/bin/safeeyes
shrinking RPATHs of ELF executables and libraries in /nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5/lib  /nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5/bin
patching script interpreter paths in /nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5
checking for references to /build in /nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5...
wrapping `/nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5/bin/.safeeyes-wrapped'...
/nix/store/phspm6ijdhzc2cbpjwqc2kk8clvkqzfb-safeeyes-2.0.5
```
