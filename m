From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baekmuk-ttf: fix hash
Date: Thu, 01 Sep 2016 03:45:06 +0000
Message-ID: <18166.c243968231@nixpkgs.nixlore.dev>
In-Reply-To: <18166@nixpkgs.nixlore.dev>
References: <18166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18166#issuecomment-243968231
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for that bit of info. I did not realize they were the same.
Still, I think the patch makes sense because base32 is what Nix reports
during builds.

On Aug 31, 2016 12:24 PM, "Joachim F." notifications@github.com wrote:

> Note that
> 
> nix-hash --type sha256 --to-base32 08ab7dffb55d5887cc942ce370f5e3
> 3b756a55fbb4eaf0b90f244070e8d51882
> 10hqspl70h141ywz1smlzdanlx9vwgsp1qrcjk68fn2xnpzpvaq8
> 
> Looks like this PR only changes the base (which is okay, I suppose, base32
> is more pleasing to the eye).
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/18166#issuecomment-243872640, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAsSbbVKU5uOS7sdG0R5L-L56g7iQLNfks5qldTXgaJpZM4Jx4MK
> .
