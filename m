From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow overriding lib
Date: Sun, 09 Dec 2018 20:26:13 +0000
Message-ID: <51109.c445568535@nixpkgs.nixlore.dev>
In-Reply-To: <51109@nixpkgs.nixlore.dev>
References: <51109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51109#issuecomment-445568535
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the issues you have with `nixpkgs/lib` as a prefix, like (1) you mentioned, but I do not quite understand the issue described in (2), could you elaborate on that? It is already impossible to have just `NIX_PATH=/path/to/nixpkgs`, it needs to be at least `NIX_PATH=nixpkgs=/path/to/nixpkgs` and probably even `NIX_PATH=nixpkgs=/path/to/nixpkgs:/path/to/nixpkgs`. And how would using `nixos-lib` as a prefix address the issue in (2)?
