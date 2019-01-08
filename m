From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moe: 1.9 -> 1.10
Date: Tue, 08 Jan 2019 00:28:57 +0000
Message-ID: <53596.c452131457@nixpkgs.nixlore.dev>
In-Reply-To: <53596@nixpkgs.nixlore.dev>
References: <53596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53596#issuecomment-452131457
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that it was loading `morc` from within its nix store prefix. That could be problematic.
