From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: 18.01 -> 18.06
Date: Sun, 29 Jul 2018 19:11:02 +0000
Message-ID: <44158.c408698852@nixpkgs.nixlore.dev>
In-Reply-To: <44158@nixpkgs.nixlore.dev>
References: <44158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44158#issuecomment-408698852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44158&attempt_id=1f05c16e-7770-4924-9de0-f016986d7f06)

Attempted: ejabberd

Partial log (click to expand)
```
shrinking /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/lib/iconv-1.0.8/priv/lib/iconv.so
shrinking /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/lib/stringprep-1.0.12/priv/lib/stringprep.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/lib  /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/bin  /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/sbin
patching script interpreter paths in /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06
/nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/lib/ejabberd-18.06/priv/bin/captcha.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/sbin/ejabberdctl: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06...
moving /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/sbin/* to /nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06/bin
/nix/store/sqpcrp95zjyx3vpdmra4gyl15xnyjgfm-ejabberd-18.06
```
