From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: startplasmacompositor broken on Wayland session, calls start_kdeinit_wrapper from wrong package
Date: Wed, 06 Dec 2017 10:36:23 +0000
Message-ID: <31686.c349600230@nixpkgs.nixlore.dev>
In-Reply-To: <31686@nixpkgs.nixlore.dev>
References: <31686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31686#issuecomment-349600230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken for me too.
> Run startplasmacompositor on latest Nixpkgs.

To note here that it worked in the past at the time https://github.com/NixOS/nixpkgs/issues/30649 was filled

Related https://github.com/NixOS/nixpkgs/pull/30610
/cc @ttuegel
