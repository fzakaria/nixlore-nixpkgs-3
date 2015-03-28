From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptsetup broken in extra-utils @ master
Date: Sat, 28 Mar 2015 20:02:05 +0000
Message-ID: <7045.c87293521@nixpkgs.nixlore.dev>
In-Reply-To: <7045@nixpkgs.nixlore.dev>
References: <7045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7045#issuecomment-87293521
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that commit is the felon. I got hit by this during nixos-rebuild on ba555339f495bd82ed08f125f68fa5e51fefcba7 and current trying to build extra-utils, last successful switch was on 7b7ab0cdaa8539738cb1be5f6005b086af6f419e. I'm using (Nix) 1.9pre4033_2be7f79.
