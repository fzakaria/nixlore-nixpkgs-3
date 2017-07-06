From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elvish: 0.5 -> 0.9
Date: Thu, 06 Jul 2017 10:20:09 +0000
Message-ID: <27158.c313357182@nixpkgs.nixlore.dev>
In-Reply-To: <27158@nixpkgs.nixlore.dev>
References: <27158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27158#issuecomment-313357182
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm works fine, but only when installed via `sudo nixos-rebuild switch -I nixpkgs=/home/tjik/nixpkgs/`

Binary from ./result/bin/ does not work (https://github.com/elves/elvish/issues/378)
