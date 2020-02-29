From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.slackclient: 1.2.1 -> 2.5.0
Date: Sat, 29 Feb 2020 22:57:11 +0000
Message-ID: <80755.c593003167@nixpkgs.nixlore.dev>
In-Reply-To: <80755@nixpkgs.nixlore.dev>
References: <80755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80755#issuecomment-593003167
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I couldn't see how errbot could have regressed - we still ship the same dependencies afterwards.

Digging a bit more trough hydra, this seems to be flaky on darwin already: https://hydra.nixos.org/build/113098164/nixlog/1

I could mark it as broken for darwin, and add a comment explaining the kind of flakyness.
