From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve organization of PHP ecosystem
Date: Thu, 16 Aug 2018 02:22:37 +0000
Message-ID: <24432.c413402547@nixpkgs.nixlore.dev>
In-Reply-To: <24432@nixpkgs.nixlore.dev>
References: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432#issuecomment-413402547
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should also be clarified why PHP extensions are called PHP packages, but most PHP packages (from the PHP community) are not available in Nixpkgs. I think eventually language-specific package sets should be abstracted out of nixpkgs and be brought in as overlays or something else.
