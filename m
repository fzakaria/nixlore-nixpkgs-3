From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.12 -> 2.0.13
Date: Wed, 19 Dec 2018 23:22:31 +0000
Message-ID: <52517.c448785379@nixpkgs.nixlore.dev>
In-Reply-To: <52517@nixpkgs.nixlore.dev>
References: <52517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52517#issuecomment-448785379
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nornagon You also need to regenerate the `deps.nix` with https://github.com/adisbladis/vgo2nix

I usually do this like:
 - Clone the Project
- Checkout to the tag
- run `vgo2nix`

Then copy the generated `deps.nix` into the tree and see if there's a diff.
