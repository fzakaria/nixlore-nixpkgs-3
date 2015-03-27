From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 05:15:20 +0000
Message-ID: <7013.c86827765@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86827765
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note that I prefer the following:

```
++ optional stdenv.cc.cc.isClang [ "--cc=clang" ];
```
