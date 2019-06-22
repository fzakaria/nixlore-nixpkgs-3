From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.scikitlearn: 0.20.3 -> 0.21.2
Date: Sat, 22 Jun 2019 14:49:19 +0000
Message-ID: <63591.c504671864@nixpkgs.nixlore.dev>
In-Reply-To: <63591@nixpkgs.nixlore.dev>
References: <63591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63591#issuecomment-504671864
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I can also successfully build it on two different nixos machines. On the machine that fails, I do actually have `/nix/store/gn4il29vjm5h2kgjm5z31m9wzk6h2lb7-python3.7-scikit-learn-0.21.2` in the store already. It tries and fails to build `python3.pkgs.scikitlearn` anyways.
