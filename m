From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] BAP update to 1.4
Date: Fri, 02 Mar 2018 00:09:44 +0000
Message-ID: <36194.c369775686@nixpkgs.nixlore.dev>
In-Reply-To: <36194@nixpkgs.nixlore.dev>
References: <36194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36194#issuecomment-369775686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36194&attempt_id=644f29f6-a714-42ff-8d1e-bd5888249d4e)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/na5r06j04pmf3gc7x7zljmdjx4d6l9cd-libbap-master-2018-03-01
shrinking /nix/store/na5r06j04pmf3gc7x7zljmdjx4d6l9cd-libbap-master-2018-03-01/lib/libbap.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/na5r06j04pmf3gc7x7zljmdjx4d6l9cd-libbap-master-2018-03-01/lib 
patching script interpreter paths in /nix/store/na5r06j04pmf3gc7x7zljmdjx4d6l9cd-libbap-master-2018-03-01
checking for references to /tmp/nix-build-libbap-master-2018-03-01.drv-0 in /nix/store/na5r06j04pmf3gc7x7zljmdjx4d6l9cd-libbap-master-2018-03-01...
/nix/store/gfiadw9lq4z3jzbzaxzxi9kh78hg5fil-ocaml-bap-1.4.0
/nix/store/5mmxzy7n8sbar19i88nd13yij2qxz8ay-python2.7-bap-1.3.1
/nix/store/na5r06j04pmf3gc7x7zljmdjx4d6l9cd-libbap-master-2018-03-01
```
