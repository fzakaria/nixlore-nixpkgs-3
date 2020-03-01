From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-web conf override broken
Date: Sun, 01 Mar 2020 09:20:06 +0000
Message-ID: <81416.c593074312@nixpkgs.nixlore.dev>
In-Reply-To: <81416@nixpkgs.nixlore.dev>
References: <81416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81416#issuecomment-593074312
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the change intentionally broke compatibility; maybe this should not have been backported to stable. In any case you should rewrite the `conf` option in Nix or if you can't call `builtins.fromJSON` on it.
