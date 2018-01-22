From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: wrong compiler?
Date: Mon, 22 Jan 2018 18:02:36 +0000
Message-ID: <34135.c359511180@nixpkgs.nixlore.dev>
In-Reply-To: <34135@nixpkgs.nixlore.dev>
References: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135#issuecomment-359511180
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, julia-git fails to build -- looks like last successful build was 2017-04-08 (!), probably should go back to being marked broken.

(you probably have it julia 0.6.0 from the period where that was the supported nixpkgs version, not from julia-git, I'd guess)
