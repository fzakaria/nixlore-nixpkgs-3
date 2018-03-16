From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Fri, 16 Mar 2018 20:30:16 +0000
Message-ID: <37141.c373836140@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-373836140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=dc35491a-ce4c-4617-959d-bb2e9260efa6)

Attempted: profanity

The following builds were skipped because they don't evaluate on x86_64-darwin: stabber

Partial log (click to expand)
```
checking for libmesode... yes
checking for ncursesw... yes
checking for wget_wch support in ncursesw... yes
checking for glib... yes
checking for curl... yes
checking for GTK... yes
checking for /usr/local/opt/readline/lib... no
configure: error: libreadline is required for profanity
builder for '/nix/store/k32p3ralizj3j20byv60qn57gzwi0kf9-profanity-0.5.1.drv' failed with exit code 1
error: build of '/nix/store/k32p3ralizj3j20byv60qn57gzwi0kf9-profanity-0.5.1.drv' failed
```
