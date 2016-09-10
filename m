From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs no longer works on Mac OS <=10.9
Date: Sat, 10 Sep 2016 16:29:01 +0000
Message-ID: <18472.c246121148@nixpkgs.nixlore.dev>
In-Reply-To: <18472@nixpkgs.nixlore.dev>
References: <18472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18472#issuecomment-246121148
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could that cause a problem on (some of) the Hydra slaves? In particular, now I glimpsed

```
ld: -rpath can only be used when targeting Mac OS X 10.5 or later
```

in a [PyQT build](http://hydra.nixos.org/build/40195338).
