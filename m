From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: init at 2.1.1
Date: Wed, 04 Sep 2019 03:51:20 +0000
Message-ID: <68019.c527728069@nixpkgs.nixlore.dev>
In-Reply-To: <68019@nixpkgs.nixlore.dev>
References: <68019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68019#issuecomment-527728069
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mrVanDalo I'm afraid so, yes. Basically, Hydra will refuse to do any IFD. Fetching your repo requires making a derivation (ie. fetchFrom...) so there is no way around it. The Nix must live in nixpkgs.
