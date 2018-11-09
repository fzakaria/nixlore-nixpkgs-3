From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-unstable broken: error loading shared libraries: libatspi.so.0
Date: Fri, 09 Nov 2018 16:38:12 +0000
Message-ID: <49634.c437417465@nixpkgs.nixlore.dev>
In-Reply-To: <49634@nixpkgs.nixlore.dev>
References: <49634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49634#issuecomment-437417465
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affects `google-chrome-beta` too now (as of nixpkgs-unstable 19.03pre158246.6141939d6e0)

```
$ google-chrome-beta 
/nix/store/g4q6zwdcfgfcvjsjjkwn8xxj7bsq2hg7-google-chrome-beta-71.0.3578.20/share/google/chrome-beta/google-chrome-beta: error while loading shared libraries: libatspi.so.0: cannot open shared object file: No such file or directory
```
