From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix doesn't seem to work with recent Hydra / restricted eval mode
Date: Tue, 27 Feb 2018 22:52:05 +0000
Message-ID: <35207.c369056142@nixpkgs.nixlore.dev>
In-Reply-To: <35207@nixpkgs.nixlore.dev>
References: <35207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35207#issuecomment-369056142
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dalaing I think there is inherently no way to do `callCabal2nix` other than IFD. At least not without a major new Nix feature.

I think there just needs to be a way to manually turn off this restriction in Hydra.
