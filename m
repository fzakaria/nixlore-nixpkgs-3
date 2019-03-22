From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: std._debug / std.normalize rename + move to automated.
Date: Fri, 22 Mar 2019 03:04:39 +0000
Message-ID: <57945.c475478101@nixpkgs.nixlore.dev>
In-Reply-To: <57945@nixpkgs.nixlore.dev>
References: <57945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57945#issuecomment-475478101
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 thanks for having a look at this. Strange that it happens only on darwin.
I've open an issue with https://github.com/luarocks/luarocks/issues/988
seems like a luarocks bug then if it expects a folder it doesn't create.

I don't follow the stable release but I think the first commit "fix version pinning" could be backported
https://github.com/NixOS/nixpkgs/pull/57945/commits/01e193b220ace2550e8b7bea6106d72f2cab6e12
