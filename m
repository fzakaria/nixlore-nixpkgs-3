From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-l2tp: 1.2.4 -> 1.2.8
Date: Wed, 15 Nov 2017 18:41:48 +0000
Message-ID: <31506.c344688105@nixpkgs.nixlore.dev>
In-Reply-To: <31506@nixpkgs.nixlore.dev>
References: <31506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31506#issuecomment-344688105
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fixed: configure flags eval failed when called with `withGnome = false`

Now it builds properly:
```shell
Build configuration: 
  --with-gnome=no
  --with-libnm-glib=no
  --enable-absolute-paths=no
  --enable-more-warnings=
  --enable-lto=no
  --enable-ld-gc=yes
```
