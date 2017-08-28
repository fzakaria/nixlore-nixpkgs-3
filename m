From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetch nixpkgs in restricted evaluation?
Date: Mon, 28 Aug 2017 11:14:21 +0000
Message-ID: <28613.c325326235@nixpkgs.nixlore.dev>
In-Reply-To: <28613@nixpkgs.nixlore.dev>
References: <28613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28613#issuecomment-325326235
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks for the tip. I wonder how to do that in practice when I am building on Hydra? I suppose that I need both Hydra itself and also the build slaves to use that prerelease version of Nix? I am not even sure how the build slaves decide which nix version to use... but I suppose this is a Hydra question now so I will close here :).
