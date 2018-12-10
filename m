From: "kkweon" <kkweon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-unstable broken: error loading shared libraries: libatspi.so.0
Date: Mon, 10 Dec 2018 19:12:45 +0000
Message-ID: <49634.c445935601@nixpkgs.nixlore.dev>
In-Reply-To: <49634@nixpkgs.nixlore.dev>
References: <49634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49634#issuecomment-445935601
X-GitHub-Login: kkweon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for `google-chrome-stable`  I'm on nixos 18.09
Is there any workaround?

```
$ google-chrome-stable
/nix/store/c29a8jwi02jffc2xhlgk6xpm4x8wljnf-google-chrome-71.0.3578.80/share/google/chrome/google-chrome: error while loading shared libraries: libatspi.so.0: cannot open shared object file: No such file or directory
```
