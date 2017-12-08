From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.setuptools: 36.7.1 -> 38.2.3
Date: Fri, 08 Dec 2017 19:32:14 +0000
Message-ID: <32244.c350351682@nixpkgs.nixlore.dev>
In-Reply-To: <32244@nixpkgs.nixlore.dev>
References: <32244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32244#issuecomment-350351682
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is now in staging and it's breaking the tests of some packages (https://hydra.nixos.org/eval/1416829?#tabs-now-fail), for example, `cloud-init`: https://hydra.nixos.org/build/65655898. What is the cause of such failures? Why were they not broken before?
