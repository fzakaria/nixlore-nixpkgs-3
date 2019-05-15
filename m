From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 16:53:30 +0000
Message-ID: <60423.c492735576@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-492735576
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, last commit is building.

Can squash the current progress then. Ideally we want to see that the deduplication doesn't change the hash of the derivation for vscode (the "`name` to `pname`" change will need to be split off before we can see that).

> Now, I created a `common.nix` file. Is this what you had in mind? I tried to import it but without luck.

Yes. Though, I think we can leave it without it. The pieces for `plat` and `archive_fmt` are quite small and they are not as important.
