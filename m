From: "logantalley" <logantalley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPostgres rPackage error
Date: Thu, 12 Aug 2021 18:19:54 +0000
Message-ID: <46208.c897866256@nixpkgs.nixlore.dev>
In-Reply-To: <46208@nixpkgs.nixlore.dev>
References: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208#issuecomment-897866256
X-GitHub-Login: logantalley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the latest stable version of nix is 2.3.15. So this package doesn't work on stable, you have to specify a newer version, right? What happens if you try using the stable version of nix?

I just did a `sudo nix-channel --update` and a `sudo nixos-rebuild switch` and I still can't build RPostgres on stable.
