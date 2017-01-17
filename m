From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: expose man pages of temporarily installed (nix-shell) packages
Date: Tue, 17 Jan 2017 12:20:55 +0000
Message-ID: <21946.c273124532@nixpkgs.nixlore.dev>
In-Reply-To: <21946@nixpkgs.nixlore.dev>
References: <21946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21946#issuecomment-273124532
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I had set `MANPATH` myself to fix  #10572. Unsetting it causes man to use `manpath` (I think) which constructs the correct manpath. (seems to check entries in `PATH` to do this)

Thanks
