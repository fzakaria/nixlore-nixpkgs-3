From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 3.0.1 -> 3.0.2
Date: Thu, 01 Nov 2018 10:27:23 +0000
Message-ID: <49581.c434998479@nixpkgs.nixlore.dev>
In-Reply-To: <49581@nixpkgs.nixlore.dev>
References: <49581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49581#issuecomment-434998479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49581&attempt_id=b796bb7b-1776-46d6-b1ff-b50b0f60afb2)

Attempted: appdaemon

Partial log (click to expand)
```
Successfully installed appdaemon-3.0.2
/build/appdaemon-3.0.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vzybadwn15f7jcmhcqxx6fcwqb4vcl3y-appdaemon-3.0.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzybadwn15f7jcmhcqxx6fcwqb4vcl3y-appdaemon-3.0.2/lib  /nix/store/vzybadwn15f7jcmhcqxx6fcwqb4vcl3y-appdaemon-3.0.2/bin
patching script interpreter paths in /nix/store/vzybadwn15f7jcmhcqxx6fcwqb4vcl3y-appdaemon-3.0.2
checking for references to /build in /nix/store/vzybadwn15f7jcmhcqxx6fcwqb4vcl3y-appdaemon-3.0.2...
wrapping `/nix/store/vzybadwn15f7jcmhcqxx6fcwqb4vcl3y-appdaemon-3.0.2/bin/appdaemon'...
/nix/store/vzybadwn15f7jcmhcqxx6fcwqb4vcl3y-appdaemon-3.0.2
```
