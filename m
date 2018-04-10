From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collission between postgresql and python*Packages.psycopg2
Date: Tue, 10 Apr 2018 00:33:19 +0000
Message-ID: <22311.c379936164@nixpkgs.nixlore.dev>
In-Reply-To: <22311@nixpkgs.nixlore.dev>
References: <22311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22311#issuecomment-379936164
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we change `psycopg2` to only use the `pg.lib`? https://github.com/NixOS/nixpkgs/issues/22311#issuecomment-276348849

I just came across this problem as well, but because I was using a custom postgresql environment with postgis loaded into it.
