From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: 6.0.42 -> 6.0.43
Date: Thu, 20 Sep 2018 13:35:40 +0000
Message-ID: <46974.c423185383@nixpkgs.nixlore.dev>
In-Reply-To: <46974@nixpkgs.nixlore.dev>
References: <46974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46974#issuecomment-423185383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46974&attempt_id=6a4d61be-7d18-4c8b-a0d2-d7d8b7b36dfd)

Attempted: praat

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2w8gfy1nb6gnm1hlis7hh1zf10s2krxb-praat-6.0.43
shrinking /nix/store/2w8gfy1nb6gnm1hlis7hh1zf10s2krxb-praat-6.0.43/bin/praat
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2w8gfy1nb6gnm1hlis7hh1zf10s2krxb-praat-6.0.43/bin
patching script interpreter paths in /nix/store/2w8gfy1nb6gnm1hlis7hh1zf10s2krxb-praat-6.0.43
checking for references to /build in /nix/store/2w8gfy1nb6gnm1hlis7hh1zf10s2krxb-praat-6.0.43...
/nix/store/2w8gfy1nb6gnm1hlis7hh1zf10s2krxb-praat-6.0.43
```
