From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding ghcWithPackages doesn't seem to work anymore
Date: Wed, 18 Oct 2017 15:26:14 +0000
Message-ID: <30360.c337629296@nixpkgs.nixlore.dev>
In-Reply-To: <30360@nixpkgs.nixlore.dev>
References: <30360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30360#issuecomment-337629296
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The override should work, but it's possible that the environment you're entering doesn't even use `ghcWithPackages`. To know for sure, I'd need the exact command line you're calling to enter the shell environment.
