From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sun, 18 Feb 2018 11:02:50 +0000
Message-ID: <9415.c366508082@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-366508082
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire as you said it may (will) crash. My solution is now really close to yours. I wanted to contribute in yours instead but I was blocked by my poor shell skills ;)

(Edit: `nixGL` can now use a specific version, manually specified by the user during `nix-build`)
