From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing for multiple users
Date: Sun, 19 Nov 2017 21:12:35 +0000
Message-ID: <31826.c345550018@nixpkgs.nixlore.dev>
In-Reply-To: <31826@nixpkgs.nixlore.dev>
References: <31826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31826#issuecomment-345550018
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> although based on the nix file I don't understand how

You are correct, the syncthing module doesn't create the user service anymore. Thanks to @peterhoeg NixOS is directly using the [unit file](https://github.com/NixOS/nixpkgs/pull/18973) provided upstream as other distros do.
