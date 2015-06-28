From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Nix to install Nix does the wrong thing in a prefix environment
Date: Sun, 28 Jun 2015 13:50:56 +0000
Message-ID: <8533.c116280269@nixpkgs.nixlore.dev>
In-Reply-To: <8533@nixpkgs.nixlore.dev>
References: <8533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8533#issuecomment-116280269
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know enough to say for sure, but I thought maybe the nixpkgs formula for nix could be improved to account for the prefix rather than have the configure for nix detect that it's being built in a prefix.
