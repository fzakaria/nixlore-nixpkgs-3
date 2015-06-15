From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "vlock -ans" as a user fails because of permission
Date: Mon, 15 Jun 2015 07:36:09 +0000
Message-ID: <8337.c111967611@nixpkgs.nixlore.dev>
In-Reply-To: <8337@nixpkgs.nixlore.dev>
References: <8337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8337#issuecomment-111967611
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm passing the `USER` environment variable to `vlock`, so it's prompting for the user passwd:

https://github.com/openlab-aux/vuizvui/blob/master/modules/user/aszlig/services/vlock/default.nix#L44-L45
