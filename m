From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: hardcoded gui settings in unit file
Date: Mon, 05 Nov 2018 21:58:18 +0000
Message-ID: <49805.c436050847@nixpkgs.nixlore.dev>
In-Reply-To: <49805@nixpkgs.nixlore.dev>
References: <49805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49805#issuecomment-436050847
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I were to guess, I guess that the command line flags take precedence over the config file, as is common for CLI tools.

It looks like this was a recent change, as part of https://github.com/NixOS/nixpkgs/pull/48119.
