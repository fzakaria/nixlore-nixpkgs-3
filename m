From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 02:41:58 +0000
Message-ID: <81207.c594294831@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594294831
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any existing Nix derivation (or documentation) you recommend I look at for learning how to use `/run/current-system/sw/share`? I've tried grepping Nixpkgs to no avail.

I've found the code https://github.com/Ulauncher/Ulauncher/blob/42b83349406c42ee8d23dc7eae1d2a9d42ba6937/ulauncher/config.py#L45.

The code to do this would be https://github.com/Ulauncher/Ulauncher/blob/42b83349406c42ee8d23dc7eae1d2a9d42ba6937/ulauncher/config.py#L26 but with `ulauncher/media/`.
