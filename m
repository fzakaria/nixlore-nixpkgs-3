From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Mon, 04 Feb 2019 10:07:49 +0000
Message-ID: <54978.c460192016@nixpkgs.nixlore.dev>
In-Reply-To: <54978@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#issuecomment-460192016
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a -h flag while removing the "-p" one that allowed to specify a specifc package. It made the script more complex for no gain now that we can specify an alternative list.
