From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libu2f-server: 1.0.1 -> 1.1.0
Date: Mon, 07 May 2018 20:11:14 +0000
Message-ID: <40138.c387188949@nixpkgs.nixlore.dev>
In-Reply-To: <40138@nixpkgs.nixlore.dev>
References: <40138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40138#issuecomment-387188949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40138&attempt_id=ed995f93-fe70-4c78-867b-c27243ad1d61)

Attempted: libu2f-server, pam_u2f

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6
shrinking /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6/bin/pamu2fcfg
shrinking /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6/lib/security/pam_u2f.so
gzipping man pages under /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6/lib  /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6/bin
patching script interpreter paths in /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6
checking for references to /build in /nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6...
/nix/store/q9cb83c73c30bsg2ajnxxhy872h84zjl-libu2f-server-1.1.0
/nix/store/0ayrrr8fmqmvzcbvy1qqlrxqj541fsrr-pam_u2f-1.0.6
```
