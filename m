From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual improvements
Date: Sun, 15 Dec 2019 15:13:06 +0000
Message-ID: <75003.c565818177@nixpkgs.nixlore.dev>
In-Reply-To: <75003@nixpkgs.nixlore.dev>
References: <75003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75003#issuecomment-565818177
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't actually know of any example where I had to abstract like that in my config. Seems like most NixOS modules already do a pretty good job at being non-repetitive. So idea: How about removing that section, and instead writing a section on abstractions in Nix in general? The abstractions presented there aren't module system specific anyways.
