From: "johnchildren" <johnchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Mon, 23 Apr 2018 07:19:36 +0000
Message-ID: <38231.c383478229@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-383478229
X-GitHub-Login: johnchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking again at this, it seems Oni has tarball releases which we could use in a similar way to VSCode's nix expression: https://github.com/thorerik/nixpkgs/blob/master/pkgs/applications/editors/vscode/default.nix

This should be all we need to "build" it, but I'm not sure how much of the VSCode expression we would need to duplicate.
