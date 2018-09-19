From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] link-grammar: init at 5.5.0
Date: Wed, 19 Sep 2018 16:22:17 +0000
Message-ID: <46863.c422866906@nixpkgs.nixlore.dev>
In-Reply-To: <46863@nixpkgs.nixlore.dev>
References: <46863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46863#issuecomment-422866906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I remember why I did not push this, I did not manage to make it work with system minisat. I wonder if we should bother though – reading some issues, they might replace it with a different solver soon.

Do we need python bindings? If yes, they should probably be moved to a separate output: see https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/volume-key/default.nix, for example.
