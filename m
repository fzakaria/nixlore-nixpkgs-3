From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between gotools and coreutils
Date: Wed, 15 Nov 2017 18:29:56 +0000
Message-ID: <31708.c344684681@nixpkgs.nixlore.dev>
In-Reply-To: <31708@nixpkgs.nixlore.dev>
References: <31708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31708#issuecomment-344684681
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would you propose doing to improve this? If they both contain the same binary we can change the precedence of one of them but that just hides the other. This is one of those cases where `nix-shell` makes a lot more sense to me.
