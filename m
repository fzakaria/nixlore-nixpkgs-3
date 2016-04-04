From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Visual Studio Code editor
Date: Mon, 04 Apr 2016 12:17:46 +0000
Message-ID: <14354.c205272260@nixpkgs.nixlore.dev>
In-Reply-To: <14354@nixpkgs.nixlore.dev>
References: <14354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14354#issuecomment-205272260
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should be using `buildNodePackage`, example: https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/applications/networking/irc/shout/default.nix
