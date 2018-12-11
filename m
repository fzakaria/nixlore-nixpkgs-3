From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox{-esr,-bin,}: update to 64.0, 60.4.0esr
Date: Tue, 11 Dec 2018 23:37:41 +0000
Message-ID: <51863.c446404549@nixpkgs.nixlore.dev>
In-Reply-To: <51863@nixpkgs.nixlore.dev>
References: <51863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51863#issuecomment-446404549
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am very sure that is likely. I have run in space limitations for the past few versions. Usually remounting the tmpfs there to around ~10GB fixed it.

Here is the log from my successful build this morning - maybe you can spot a difference.

https://gist.githubusercontent.com/andir/801ea00e002c8c4bc97a09cf1593a771/raw/439c90a67860e96ea49d941d616559ef7a8e3cd3/gistfile1.txt
