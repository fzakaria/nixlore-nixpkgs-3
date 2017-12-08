From: "lesscodeless" <lesscodeless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Fri, 08 Dec 2017 14:00:19 +0000
Message-ID: <20649.c350269751@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-350269751
X-GitHub-Login: lesscodeless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does current Julia-NixOS-users deal with hard-coded references to `/sbin/ldconfig` when attempting to use Julia packages? E.g. try a `Pkg.add("RCall")` followed by `using RCall` to see what I mean.

Greping for `ldconfig` in a `~/.julia` folder with some packages in it shows that this is a recurring pattern.
