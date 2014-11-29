From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to Perl 5.20
Date: Sat, 29 Nov 2014 13:48:47 +0000
Message-ID: <4805.c64952382@nixpkgs.nixlore.dev>
In-Reply-To: <4805@nixpkgs.nixlore.dev>
References: <4805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4805#issuecomment-64952382
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to current staging, and I'm getting 

```
error: substituter `download-from-binary-cache.pl' died unexpectedly
```

on any nix building attempt (unless I disable substituters).
