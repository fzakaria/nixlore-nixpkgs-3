From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bring back `rubyLibs`, as people are still using it.
Date: Wed, 15 Apr 2015 03:00:00 +0000
Message-ID: <6580.c93167035@nixpkgs.nixlore.dev>
In-Reply-To: <6580@nixpkgs.nixlore.dev>
References: <6580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6580#issuecomment-93167035
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly confused by the whole bundix thing as someone who just wants to use existing ruby gems for other stuff. It seems quite substantially different from all the other nix language ecosystems and I don't really see compelling reason for it to be. It doesn't seem like the common case is someone developing new ruby stuff using nix, but rather wanting nix to be a package manager and thus finding a bunch of existing ruby packages floating around pre-packaged so they don't have to worry about where they come from or what they depend on.
