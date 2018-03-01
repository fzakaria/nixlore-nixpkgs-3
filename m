From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Thu, 01 Mar 2018 14:23:57 +0000
Message-ID: <36127.c369606902@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-369606902
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine, but I'd like to merge this after fixing the current [test failures](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.virtualbox.simple-cli.x86_64-linux), which are twofold: First, they fail for some reason and second they don't give any output from the guests since a while.
