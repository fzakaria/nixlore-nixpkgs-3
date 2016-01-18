From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.2.4 -> 0.2.8
Date: Mon, 18 Jan 2016 18:13:48 +0000
Message-ID: <12452.c172610408@nixpkgs.nixlore.dev>
In-Reply-To: <12452@nixpkgs.nixlore.dev>
References: <12452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12452#issuecomment-172610408
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Profpatsch: I haven’t been able to find the cause other than that the service file that should create the socket is not recognized

There's an `$out/usr` subdirectory that shouldn't be there. I'll fix that and see if it solves the problem.
