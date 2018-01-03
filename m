From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript-0.11.7 fails to compile on unstable (dependencies)
Date: Wed, 03 Jan 2018 15:19:47 +0000
Message-ID: <33355.c355037652@nixpkgs.nixlore.dev>
In-Reply-To: <33355@nixpkgs.nixlore.dev>
References: <33355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33355#issuecomment-355037652
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, in nixpkgs, ansi-terminal defaults to version 0.7.1.1. As noted above, purescript currently requires `ansi-terminal >=0.6.2 && <0.7`.
