From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack (haskell tool) docker fails on nixos
Date: Thu, 26 Jul 2018 11:59:51 +0000
Message-ID: <44120.c408073199@nixpkgs.nixlore.dev>
In-Reply-To: <44120@nixpkgs.nixlore.dev>
References: <44120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44120#issuecomment-408073199
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround I generally use for that is to use `--docker-stack-exe download` which asks stack to re-install itself inside the container instead of mounting the host's stack
