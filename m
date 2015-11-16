From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysql.package needs to be set, but does not appear in man configuration.nix
Date: Mon, 16 Nov 2015 18:03:54 +0000
Message-ID: <10917.c157121153@nixpkgs.nixlore.dev>
In-Reply-To: <10917@nixpkgs.nixlore.dev>
References: <10917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10917#issuecomment-157121153
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have the same problem with `15.09`. So what do you have to set `services.mysql.package` to? Edit: Aha there is an example in nix expression - `services.mysql.package = pkgs.mysql;` worked for me.
