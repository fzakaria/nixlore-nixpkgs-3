From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab doesn't work on non-NixOS host systems
Date: Tue, 23 Feb 2016 23:01:42 +0000
Message-ID: <11592.c187954770@nixpkgs.nixlore.dev>
In-Reply-To: <11592@nixpkgs.nixlore.dev>
References: <11592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11592#issuecomment-187954770
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz That's what I figured also in the meantime. But doing a `nix-env -qaP` gives you all those cool packages to try out and it's disappointing when they fail. Maybe something like `platforms = platforms.nixos`?
