From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] procps-ng: 3.3.13 -> 3.3.14, fix source hash issue
Date: Thu, 19 Apr 2018 18:38:59 +0000
Message-ID: <39167.c382838940@nixpkgs.nixlore.dev>
In-Reply-To: <39167@nixpkgs.nixlore.dev>
References: <39167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39167#issuecomment-382838940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39167&attempt_id=807f6de7-e5bd-4425-94dd-53975178aa22)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/bin/watch
shrinking /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/bin/top
shrinking /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/sbin/sysctl
gzipping man pages under /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/lib  /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/bin  /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/sbin
patching script interpreter paths in /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14
checking for references to /build in /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14...
moving /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/sbin/* to /nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14/bin
/nix/store/x5xql6sy6cj7zrwq9gsm15bhjd253vrs-procps-3.3.14
```
