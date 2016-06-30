From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass username and password to nix-prefetch-git
Date: Thu, 30 Jun 2016 10:16:15 +0000
Message-ID: <2427.c229619130@nixpkgs.nixlore.dev>
In-Reply-To: <2427@nixpkgs.nixlore.dev>
References: <2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2427#issuecomment-229619130
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another way of doing it, this one generates the ssh_config from within nix and injects it into the nixPath

https://gist.github.com/cleverca22/8b1b21a25a1d18fbcf558d23c36767cc
