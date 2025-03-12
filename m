From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Wed, 12 Mar 2025 09:27:23 +0000
Message-ID: <81418.c2717210743@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2717210743
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If a package manager does not provide a `groups` functionality as in Arch, the other distros can use metapackages, but it is not an effective solution imho. If Nix provides something like `groups` would be great.

Unfortunately it doesn't or at least I don't think based on the documentation I am reading. One possible way is symbolic link like modrinth (owned by @getchoo) uses modrinth-unwrapped so in total there is a couple of ways of doing it one which I already suggested (json file) and two symbolic link example which I just mentioned in this comment but I can't think or see anymore suggestions than this, if you have a better way of doing this please add some feedback.
