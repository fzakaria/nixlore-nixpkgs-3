From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env uses a ton of memory
Date: Thu, 26 Jan 2023 19:04:47 +0000
Message-ID: <38635.c1405469626@nixpkgs.nixlore.dev>
In-Reply-To: <38635@nixpkgs.nixlore.dev>
References: <38635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38635#issuecomment-1405469626
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got the same behaviour, tried `nix-env -qaP firefox` from the [chapter 4](https://nixos.org/manual/nix/stable/package-management/basic-package-mgmt.html) of Nix Manual

Although officially considered unstable, I recommend [`nix search`](https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-search.html).
