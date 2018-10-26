From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various security issues
Date: Fri, 26 Oct 2018 13:54:04 +0000
Message-ID: <49150.c433415643@nixpkgs.nixlore.dev>
In-Reply-To: <49150@nixpkgs.nixlore.dev>
References: <49150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49150#issuecomment-433415643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49150&attempt_id=532fe704-484a-4e2e-9525-7bda8edb5d9f)

Attempted: sddm, taglib, yara

The following builds were skipped because they don't evaluate on aarch64-linux: batik, kiwix

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0/lib  /nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0/libexec  /nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0/bin
patching script interpreter paths in /nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0
/nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0/share/sddm/scripts/wayland-session: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0/share/sddm/scripts/Xsession: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/59w9rx2yqs8wlhqamby4rx7cd1jxhc05-sddm-0.18.0
/nix/store/l6kbpaql9kq8axfdbm03bdylwx9drl71-taglib-1.11.1
/nix/store/15ss7z3pj1h80z45wwmsv37b32pc05ld-yara-3.8.1
```
