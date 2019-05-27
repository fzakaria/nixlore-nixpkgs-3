From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Control+letter doesn't work in terminal
Date: Mon, 27 May 2019 12:27:10 +0000
Message-ID: <62092.c496195942@nixpkgs.nixlore.dev>
In-Reply-To: <62092@nixpkgs.nixlore.dev>
References: <62092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62092#issuecomment-496195942
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that this is in fact something bash-specific. `fish` works just fine. Also, the problem is there even if I drop all bash-specific configuration from my `configuration.nix` file.
