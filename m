From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Tue, 20 Aug 2019 21:49:13 +0000
Message-ID: <38535.c523208720@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-523208720
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxij @matthewbauer I'm still seeing issues even with #66992 applied locally; specifically because the `walter` theme is setting `RPS1`
> ![image](https://user-images.githubusercontent.com/630909/63385642-608ab500-c36f-11e9-9f56-5b7d7da77c52.png)

Does ```unset RPS1``` help with this?
