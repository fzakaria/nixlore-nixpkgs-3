From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubyLibs.bundler broken - don't know how to set dontPatchShebangs = 1;
Date: Fri, 21 Feb 2014 20:40:50 +0000
Message-ID: <1804.c35771236@nixpkgs.nixlore.dev>
In-Reply-To: <1804@nixpkgs.nixlore.dev>
References: <1804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1804#issuecomment-35771236
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And just now that I decided to submit a bug, I remember:

```
pkgs.lib.overrideDerivation pkgs.rubyLibs.bundler (oldAttrs: { dontPatchShebangs = 1; });
```

Build passes, will report later if bundler actually works. :-)
