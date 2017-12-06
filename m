From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ed: fix docs location. Fixes #32150. Supersedes #32315.
Date: Wed, 06 Dec 2017 20:50:22 +0000
Message-ID: <32322.c349770466@nixpkgs.nixlore.dev>
In-Reply-To: <32322@nixpkgs.nixlore.dev>
References: <32322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32322#issuecomment-349770466
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After @orivej suggested it could be omitted, I confirmed that it made no difference on my system, so we removed it.
Could you test cross? The magic powers of nix may be strong enough :-)
Let's now test and/or wait for input and confirmation from others before changing it again.
