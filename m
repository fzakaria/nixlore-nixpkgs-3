From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python doc: update virtualenv section
Date: Wed, 27 May 2020 23:28:40 +0000
Message-ID: <55265.c634997092@nixpkgs.nixlore.dev>
In-Reply-To: <55265@nixpkgs.nixlore.dev>
References: <55265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55265#issuecomment-634997092
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another sorry for resurrecting this PR, but the [example](https://nixos.wiki/wiki/Python#Emulating_virtualenv_with_nix-shell) giving in the wiki is (maybe?) wrong?
> 
> Shouldn't `in pkgs.stdenv.mkShell {` be `in pkgs.mkShell {`?

yes. The wiki allows logins via github, if you want to fix it.
