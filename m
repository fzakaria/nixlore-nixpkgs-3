From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: Fix usage as Firefox plugin
Date: Tue, 04 Feb 2020 19:48:50 +0000
Message-ID: <79190.c582084022@nixpkgs.nixlore.dev>
In-Reply-To: <79190@nixpkgs.nixlore.dev>
References: <79190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79190#issuecomment-582084022
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this not fixable by changing the `lndir` command to first dereference symlink in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/wrapper.nix#L160 ? That seems like a more appropriate fix
