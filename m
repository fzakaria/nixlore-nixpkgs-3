From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install clojure and leiningen into the same environment
Date: Wed, 29 Oct 2014 20:17:26 +0000
Message-ID: <4720.c60996904@nixpkgs.nixlore.dev>
In-Reply-To: <4720@nixpkgs.nixlore.dev>
References: <4720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4720#issuecomment-60996904
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how this is a bug. You should set the priority on which one you want to be more ‘prominent’ in your environment.

Even better, you shouldn't use `nix-env -i` but instead write an expression that determines what you actually need.
