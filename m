From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotenv: fix broken package
Date: Tue, 12 Nov 2019 01:36:42 +0000
Message-ID: <73256.c552694065@nixpkgs.nixlore.dev>
In-Reply-To: <73256@nixpkgs.nixlore.dev>
References: <73256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73256#issuecomment-552694065
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cptrodolfox I'm not quite sure I follow you.

So `dotenv-0.8.0.2` (the current version in nixpkgs), is completely broken and there is no way to fix it?

Even with your following fix?

> ```nix
> dotenv = addBuildTool super.dotenv pkgs.buildPackages.coreutils;
> ```
