From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Mon, 03 Sep 2018 11:54:30 +0000
Message-ID: <45933.c418092920@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-418092920
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that too, it doesn't seem to set the actual derivation attrs (i.e. `drv.passthru.attr` would work, but not plain `drv.attr`)
