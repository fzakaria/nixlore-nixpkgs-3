From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mudlet: 3.0.0-delta -> 4.0.3 (fixes broken package)
Date: Sat, 07 Sep 2019 06:59:31 +0000
Message-ID: <68158.r285160193@nixpkgs.nixlore.dev>
In-Reply-To: <68158@nixpkgs.nixlore.dev>
References: <68158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68158#pullrequestreview-285160193
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

there are too many changes in the lua generated packages list. I wonder if some of them are linked with the luarocks update.
Many seem to have changed to luafr.org, which is a mirror of the luarocks server. Are you based in france by any chance @pstn ? This is something I need to fix in luarocks2nix Meanwhile you could just restrict the changes in in generated-packages.nix to only the changes you need (with git add -p).
