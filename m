From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python doc: update virtualenv section
Date: Wed, 27 May 2020 22:41:26 +0000
Message-ID: <55265.c634981561@nixpkgs.nixlore.dev>
In-Reply-To: <55265@nixpkgs.nixlore.dev>
References: <55265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55265#issuecomment-634981561
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another sorry for resurrecting this PR, but the [example](https://nixos.wiki/wiki/Python#Emulating_virtualenv_with_nix-shell) giving in the wiki is (maybe?) wrong?

Shouldn't `in pkgs.stdenv.mkShell {` be `in pkgs.mkShell {`?
