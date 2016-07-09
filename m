From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make default config an argument default instead of using null check
Date: Sat, 09 Jul 2016 20:09:06 +0000
Message-ID: <16416.c231553355@nixpkgs.nixlore.dev>
In-Reply-To: <16416@nixpkgs.nixlore.dev>
References: <16416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16416#issuecomment-231553355
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm also keep in mind that this anticipates the pure-impure split in my cross compiling branch. I'd be able to make `impure.nix` just fallback arguments, basically.
