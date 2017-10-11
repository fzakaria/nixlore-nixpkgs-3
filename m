From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 17:35:18 +0000
Message-ID: <30284.c335888453@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-335888453
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq for Nix-Darwin we'll need something like [this](https://github.com/therealpxc/nix-darwin/commit/6b3310e88dd199ba90a9fd1412e12c0280e8bbee) if we want it to plug in here. I'm not sure that's the exact way we want to do it (I think I remember LnL saying it used to work this way but no longer does, and we should find out why). We should consult with LnL when it's time, after this gets merged for Nixpkgs and NixOS.
