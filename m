From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Tue, 25 Sep 2018 12:22:40 +0000
Message-ID: <47159.c424320925@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424320925
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli thanks, I cherry picked that commit!

I can confirm this is working with Postgres and Redis, and that `adminpassFile` does what it's supposed to (https://github.com/eqyiel/dotfiles/blob/dff548627e65fd06a318de4d38f892768eaec1b0/nix/.config/nixpkgs/nixops/realms/maher.fyi/config/nextcloud.nix#L8-L77)

There's definitely room for improvement (like setting up federation and stuff), but if there's nothing else I think this should be good to go :+1:
