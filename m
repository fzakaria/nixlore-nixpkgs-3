From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Tue, 24 Apr 2018 18:50:54 +0000
Message-ID: <39416.c384040768@nixpkgs.nixlore.dev>
In-Reply-To: <39416@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416#issuecomment-384040768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39416&attempt_id=6707f216-5f27-4ccf-b768-c6c54982be55)

Attempted: osquery

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2
shrinking /nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2/bin/osqueryd
shrinking /nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2/bin/osqueryi
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2/bin
patching script interpreter paths in /nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2
/nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2/etc/init.d/osqueryd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2...
/nix/store/zih5v86ddlspnz6srbpmh5nhffcyvfb0-osquery-3.2.2
```
