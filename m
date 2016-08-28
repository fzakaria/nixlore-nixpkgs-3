From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-image module: add virtualBoxImage
Date: Sun, 28 Aug 2016 14:03:56 +0000
Message-ID: <17587.c242976553@nixpkgs.nixlore.dev>
In-Reply-To: <17587@nixpkgs.nixlore.dev>
References: <17587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17587#issuecomment-242976553
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that in 80660f8 I eliminated the `vdi` generation step since it could be bypassed using a `vmdk` wrapper to the raw image.

Maybe another job which depends on this one could extract the `vdi` from the `ova` if needed?
