From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypari2: init at 1.1.4
Date: Sat, 14 Apr 2018 15:39:41 +0000
Message-ID: <38782.c381337818@nixpkgs.nixlore.dev>
In-Reply-To: <38782@nixpkgs.nixlore.dev>
References: <38782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38782#issuecomment-381337818
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The installPhase should probably be reviewed as it is non-standarad and I'm not entirely sure if thats the best way to do it. 

It looks good.

> With the standard installPhase the required file auto_paridecl.pxd is not generated.

Does upstream know?

I've removed the `installPhase` and the package seems to build fine.
