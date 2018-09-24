From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.secrets` is undocumented and appears broken
Date: Mon, 24 Sep 2018 00:17:29 +0000
Message-ID: <41608.c423858720@nixpkgs.nixlore.dev>
In-Reply-To: <41608@nixpkgs.nixlore.dev>
References: <41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41608#issuecomment-423858720
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [rebased version of the PR](https://github.com/NixOS/nixpkgs/compare/master...lopsided98:grub-initrd-secrets) that should fix the `copyKernels` issue. @mdorman If you want to test it and it works for you I'll make a new PR for it.

It still isn't backwards compatible, but the change is documented in the changelog.
