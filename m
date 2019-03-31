From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: use own yarn2nix
Date: Sun, 31 Mar 2019 07:51:09 +0000
Message-ID: <58597.c478320137@nixpkgs.nixlore.dev>
In-Reply-To: <58597@nixpkgs.nixlore.dev>
References: <58597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58597#issuecomment-478320137
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it’s essentially the same. If yarn2nix already works for you, vendoring might be the best solution for now.

I’m not exactly sure why nomeata’s version was pulled from nixpkgs, but I could think about upstreaming my library to nixpkgs & make it beta. Next problem: I use `hnix` which is regularly broken sadly :(
