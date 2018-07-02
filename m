From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 3.43.16 -> 7.5.7
Date: Mon, 02 Jul 2018 14:26:40 +0000
Message-ID: <42869.c401823500@nixpkgs.nixlore.dev>
In-Reply-To: <42869@nixpkgs.nixlore.dev>
References: <42869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42869#issuecomment-401823500
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should remove mkYarnPackage from nixpkgs as it's misleading maintainers that they can use it in nixpkgs. Because it does IFD it can't be used by hydra.
