From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Wed, 17 Jun 2015 19:55:52 +0000
Message-ID: <8363.c112927813@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-112927813
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat nix itself knows to look for them in a derivation. It allows the new Mac OS sandboxing mechanism to be selectively broken in the occasional cases when we need to be impure.
