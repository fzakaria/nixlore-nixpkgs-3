From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxengine-evo: init at 2.6.4
Date: Thu, 18 Jul 2019 02:51:28 +0000
Message-ID: <64408.r263339074@nixpkgs.nixlore.dev>
In-Reply-To: <64408@nixpkgs.nixlore.dev>
References: <64408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64408#pullrequestreview-263339074
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We don't like to maintain patches in `nixpkgs` if they exist elsewhere and can be pulled down. Duplication of code, among other things.

I ran the game and had a few errors like this:
```
error << pxt->load: file '/nix/store/gds3sl3alkqwzzd9wk47xywldvy224lb-nxengine-evo-2.6.4/share/nxengine/data/pxt/fx08.pxt' not found. >>
```
The game seemed booted up, so I'm not sure if that is a problem or not.
