From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add nginxModules.brotli
Date: Thu, 21 Jan 2016 17:26:57 +0000
Message-ID: <12525.c173644481@nixpkgs.nixlore.dev>
In-Reply-To: <12525@nixpkgs.nixlore.dev>
References: <12525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12525#issuecomment-173644481
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `brotliUnstable` could simply be `brotli.overrideDerivation { src = ... }`, given that (I think) it's identical outside of the source link.
