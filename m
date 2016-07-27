From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lean's cmake discovers non-nix lua
Date: Wed, 27 Jul 2016 07:51:30 +0000
Message-ID: <17260.c235512521@nixpkgs.nixlore.dev>
In-Reply-To: <17260@nixpkgs.nixlore.dev>
References: <17260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17260#issuecomment-235512521
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lean version in nixpkgs is pretty old.  Lua support has since been removed by upstream, so it would be enough to switch to a newer git revision to fix this.
