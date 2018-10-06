From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcde: 2.8.1 -> 2.9.2
Date: Sat, 06 Oct 2018 09:28:49 +0000
Message-ID: <47958.c427559713@nixpkgs.nixlore.dev>
In-Reply-To: <47958@nixpkgs.nixlore.dev>
References: <47958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47958#issuecomment-427559713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47958&attempt_id=ca234d05-bf6f-461d-a8bf-7213db530a66)

Attempted: abcde

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2
gzipping man pages under /nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2/bin
patching script interpreter paths in /nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2
/nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2/bin/cddb-tool: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2/bin/abcde: interpreter directive changed from "/bin/bash" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash"
/nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2/bin/abcde-musicbrainz-tool: interpreter directive changed from "/usr/bin/perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2...
/nix/store/flng0ak6839p9xv9gjadld7ymb6nl55s-abcde-2.9.2
```
