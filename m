From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ferm
Date: Thu, 25 Aug 2016 19:51:34 +0000
Message-ID: <17908.c242514642@nixpkgs.nixlore.dev>
In-Reply-To: <17908@nixpkgs.nixlore.dev>
References: <17908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17908#issuecomment-242514642
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review status: 4 of 5 files reviewed at latest revision, 2 unresolved discussions.

---

_[nixos/modules/services/networking/ferm.nix, line 57 [r1]](https://reviewable.io:443/reviews/nixos/nixpkgs/17908#-KQ0cl2z4zPxX94sVKmP:-KQ1Htvc-ojl1ZP-qAis:b-xt5w0w) ([raw file](https://github.com/nixos/nixpkgs/blob/cdd67979040020ac819f1d01824e6b75f7d49b06/nixos/modules/services/networking/ferm.nix#L57)):_

*Previously, grahamc (Graham Christensen) wrote…*
> These confused me for a bit, but I get it now. I think you need to specify `Type = "oneshot"` though, based on https://github.com/MaxKellermann/ferm/blob/master/ferm.service
>
> In this case it does "simple" or "oneshot" does not make semantically a difference. The important
> option is "RemainAfterExit", so reload and stop works (my version basically is the one from Arch). But I changed it to oneshot so it is consistent with the official version.

---

_Comments from [Reviewable](https://reviewable.io:443/reviews/nixos/nixpkgs/17908)_
