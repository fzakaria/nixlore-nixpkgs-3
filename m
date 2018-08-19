From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: 1.20.7 -> 1.21.0
Date: Sun, 19 Aug 2018 19:00:30 +0000
Message-ID: <45331.c414148070@nixpkgs.nixlore.dev>
In-Reply-To: <45331@nixpkgs.nixlore.dev>
References: <45331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45331#issuecomment-414148070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45331&attempt_id=cda2b330-3088-4c8d-973c-fda5b1e64b55)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
shrinking /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3/bin/enlightenment_filemanager
shrinking /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3/bin/enlightenment_start
shrinking /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3/bin/enlightenment_imc
shrinking /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3/bin/enlightenment
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3/lib  /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3/bin
patching script interpreter paths in /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3
/nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3...
/nix/store/nai5l41yri5q9ba9r0dv15bbxbx8jw0f-enlightenment-0.22.3
```
