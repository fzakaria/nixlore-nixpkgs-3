From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Package scuttlebot
Date: Sat, 28 Jul 2018 10:11:26 +0000
Message-ID: <43661.c408596982@nixpkgs.nixlore.dev>
In-Reply-To: <43661@nixpkgs.nixlore.dev>
References: <43661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43661#issuecomment-408596982
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 I followed the current instructions for packaging node packages [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md). The pertinent line:

> Run the script: `cd pkgs/development/node-packages && ./generate.sh`.

`generate.sh` triggers a rerun of `node2nix` on the package sets, which leads to this merge conflict.
