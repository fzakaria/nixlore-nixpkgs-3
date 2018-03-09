From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: 2.0.16 -> 2.0.17
Date: Fri, 09 Mar 2018 23:44:33 +0000
Message-ID: <36708.c371977096@nixpkgs.nixlore.dev>
In-Reply-To: <36708@nixpkgs.nixlore.dev>
References: <36708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36708#issuecomment-371977096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36708&attempt_id=72166937-9b30-47bd-b873-2ec6f9f16da4)

Partial log (click to expand)
```
*** uWSGI is ready, launch it with ./uwsgi ***
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0c3pddyxxhh99shc069wp1c9yp7w43ps-uwsgi-2.0.17
shrinking /nix/store/0c3pddyxxhh99shc069wp1c9yp7w43ps-uwsgi-2.0.17/bin/uwsgi
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0c3pddyxxhh99shc069wp1c9yp7w43ps-uwsgi-2.0.17/lib  /nix/store/0c3pddyxxhh99shc069wp1c9yp7w43ps-uwsgi-2.0.17/bin
patching script interpreter paths in /nix/store/0c3pddyxxhh99shc069wp1c9yp7w43ps-uwsgi-2.0.17
checking for references to /build in /nix/store/0c3pddyxxhh99shc069wp1c9yp7w43ps-uwsgi-2.0.17...
/nix/store/0c3pddyxxhh99shc069wp1c9yp7w43ps-uwsgi-2.0.17
```
