From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Sun, 29 Sep 2019 04:10:35 +0000
Message-ID: <69834.c536247176@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#issuecomment-536247176
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hedning 
I dont know how I can perform this changes. For the first one, Do I need to create a patch for my pkg and in this other pkg, somehow download and install this `typelib` from `vte`?

And for the second, I should change in the `instalPhase` to use absolutePath right? I tried to use inside the `installPhase` `Posix.system("@coreutils@/bin/mkdir -p $out/share/gnome-shell/extensions");` but is not working :/
