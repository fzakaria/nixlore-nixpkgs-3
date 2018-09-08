From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] default to including "man" in outputsToInstall
Date: Sat, 08 Sep 2018 22:47:37 +0000
Message-ID: <35884.c419677810@nixpkgs.nixlore.dev>
In-Reply-To: <35884@nixpkgs.nixlore.dev>
References: <35884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35884#issuecomment-419677810
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix only started looking at outputsToInstall Nix 2.0, IIRC. Previously it would just install everything. See https://github.com/NixOS/nix/pull/815
