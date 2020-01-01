From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Wed, 01 Jan 2020 21:35:30 +0000
Message-ID: <70631.c570085306@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-570085306
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this can be closed safely, there's 
```nix
pkgs.emacs.override { imagemagick = pkgs.imagemagickBig; }
```

which adds imagemagick support (at least it works for telega). @Anton-Latukha, can you try it?
