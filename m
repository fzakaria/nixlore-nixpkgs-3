From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-mac: init at 0.9.4
Date: Sat, 30 Apr 2016 13:12:54 +0000
Message-ID: <12255.c215962426@nixpkgs.nixlore.dev>
In-Reply-To: <12255@nixpkgs.nixlore.dev>
References: <12255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12255#issuecomment-215962426
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, but how is this supposed to work?
The nix expression for gnupg explicitly goes into `bin/` subdirectory of `$pinentry`.
