From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression caused by "xorg-server: enable DRI3 (close #5381)"
Date: Mon, 06 Apr 2015 19:16:11 +0000
Message-ID: <5583.c90203648@nixpkgs.nixlore.dev>
In-Reply-To: <5583@nixpkgs.nixlore.dev>
References: <5583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5583#issuecomment-90203648
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe there has been some maintenance bump that fixes the problem, but if it's difficult to reproduce reliable, it won't be easy to find which one. We/I could try picking all xorg minor bumps, which should be relatively safe, I hope.
