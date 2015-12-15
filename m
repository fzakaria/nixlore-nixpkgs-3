From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add erlang modules
Date: Tue, 15 Dec 2015 14:10:12 +0000
Message-ID: <11651.c164775532@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651#issuecomment-164775532
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the build now works on my NixOS done like this:

nix-build ~/code/nixpkgs/ -vv -A erlangPackages --option build-use-chroot true
