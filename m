From: "JorisE" <JorisE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Tue, 18 Jun 2019 18:16:46 +0000
Message-ID: <62769.c503251893@nixpkgs.nixlore.dev>
In-Reply-To: <62769@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#issuecomment-503251893
X-GitHub-Login: JorisE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @JorisE I had a chance to play around with this a bit. I'm no `automake` guru, but I think this might be better: [JorisE/nixpkgs@sngrep...aanderse:sngrep](https://github.com/JorisE/nixpkgs/compare/sngrep...aanderse:sngrep)
> 
> If you like the changes feel free to merge them into this PR.

I had to look into this, as I am also in no way a `automake` guru, so now I am also not sure what the best way is :) Using autoreconf does work, but upstream suggests using `./bootstrap.sh`.
