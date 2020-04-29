From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Wed, 29 Apr 2020 00:41:24 +0000
Message-ID: <85576.c620926970@nixpkgs.nixlore.dev>
In-Reply-To: <85576@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#issuecomment-620926970
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. I can try to review sometime if you update the hash.

On Tue, Apr 28, 2020, 6:46 PM Benjamin Slade <notifications@github.com>
wrote:

> You should always try to build it locally via nix-build -A gargoyle
> before pushing a PR. saves everyone time. And if you can't for some reason,
> then mark your PR as draft and ask OfBorg (i.e. GrahamcOfBorg like I did
> above) to build your package, though it's nice to limit your builds due to
> OfBorg being a shared resource.
>
> For some reason I must have altered the sha256 after building, but before
> pushing, because I've been running 2019.01.01 on my system locally for a
> while now.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/85576#issuecomment-620894354>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYI7UJBHPYON6EWS77XLRO5MDTANCNFSM4ML5GEXA>
> .
>
