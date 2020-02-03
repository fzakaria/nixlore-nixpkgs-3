From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto upgrade doesn't work when there is more than one channel
Date: Mon, 03 Feb 2020 07:57:36 +0000
Message-ID: <79010.c581283395@nixpkgs.nixlore.dev>
In-Reply-To: <79010@nixpkgs.nixlore.dev>
References: <79010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79010#issuecomment-581283395
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it the way how channel(s) are supposed to be used? To have couple of them configured by nix-channel —add, update them with nix-channel —update and reference them in configuration.nix with import <channel name>?

If yes then I would expect nix-rebuild —upgrade to update all present channels...
