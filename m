From: "mgrbyte" <mgrbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garabage causes recompile of emacs24
Date: Mon, 09 Jun 2014 01:45:22 +0000
Message-ID: <2852.c45455164@nixpkgs.nixlore.dev>
In-Reply-To: <2852@nixpkgs.nixlore.dev>
References: <2852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2852#issuecomment-45455164
X-GitHub-Login: mgrbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re-compile only happens with a proceeding nix-collect-garbage run (with or without -d)
