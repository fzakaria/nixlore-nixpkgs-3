From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 06 Sep 2016 15:41:20 +0000
Message-ID: <16391.c244993117@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-244993117
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've run

```
./maintainers/scripts/copy-tarballs.pl --expr '(import ./. {}).texlive'
```

but that didn't find many texlive tarballs (only http://lipa.ms.mff.cuni.cz/~cunav5am/nix/texlive-2016/texlive-20160523b-source.tar.xz)...
