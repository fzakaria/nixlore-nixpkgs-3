From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.12 -> 3.43.16
Date: Wed, 01 Feb 2017 11:01:40 +0000
Message-ID: <22341.c276629975@nixpkgs.nixlore.dev>
In-Reply-To: <22341@nixpkgs.nixlore.dev>
References: <22341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22341#issuecomment-276629975
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ruby in my global path, so maybe that's why it runs here without it. I have just added it in and running ```./result/bin/heroku --help``` (and the other subcommands) work fine although I do get the peculiar message, when run without any arguments.
