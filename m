From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mercurial: drop support for hgk GUI extension
Date: Tue, 01 Nov 2016 16:39:23 +0000
Message-ID: <20059.c257617841@nixpkgs.nixlore.dev>
In-Reply-To: <20059@nixpkgs.nixlore.dev>
References: <20059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20059#issuecomment-257617841
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main benefit is expression will become simpler. 

> so by default hgk won't work

this is another benefit: we won't lie to users that we have working hgk

```
$ hg view --config "extensions.hgk="
/bin/sh: hgk: command not found
```

EDIT: perhaps I'm not running hgk correctly... I'll try to launch it on another machine
