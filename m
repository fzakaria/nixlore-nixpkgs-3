From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: add a new importJSON function
Date: Mon, 29 Feb 2016 13:47:06 +0000
Message-ID: <13552.c190217669@nixpkgs.nixlore.dev>
In-Reply-To: <13552@nixpkgs.nixlore.dev>
References: <13552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13552#issuecomment-190217669
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's also replace 
`pkgs/build-support/build-maven.nix:  info = builtins.fromJSON (builtins.readFile infoFile);`
 and then merge.
