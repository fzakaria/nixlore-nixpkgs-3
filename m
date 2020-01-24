From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubectl autocompletion does not work with ohMyZsh
Date: Fri, 24 Jan 2020 16:44:57 +0000
Message-ID: <78424.c578208388@nixpkgs.nixlore.dev>
In-Reply-To: <78424@nixpkgs.nixlore.dev>
References: <78424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78424#issuecomment-578208388
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine on my end.
Could you post the results of `nix-info -m`?

And just to be sure, what is the result of `nixos-option programs.zsh.enableCompletion`?
