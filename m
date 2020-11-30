From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Mon, 30 Nov 2020 03:23:37 +0000
Message-ID: <20649.c735522620@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-735522620
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

I've been working on a tool for creating Julia environments in Nix now that the new and improved `Pkg3` and `Pkg.Artifacts` systems exist. It's brand new and I've only tried it with a small number of packages, but it seems to work. I'd love any feedback or bug reports. You can find it here: https://github.com/thomasjm/julia2nix
