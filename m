From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser: H.264 videos don't work
Date: Wed, 11 Jul 2018 15:54:03 +0000
Message-ID: <43363.c404220661@nixpkgs.nixlore.dev>
In-Reply-To: <43363@nixpkgs.nixlore.dev>
References: <43363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43363#issuecomment-404220661
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can play the video on the version of qutebrowser on `nixos-unstable`:
```
qutebrowser v1.4.0
Git commit: 
Backend: QtWebEngine (Chromium 65.0.3325.230)

CPython: 3.6.5
Qt: 5.11.1
PyQt: 5.10.1
```
However, I guess this is probably due to an upgraded version of Qt instead of qutebrowser. Might have to do `git-bisect` to find out.
