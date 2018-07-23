From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland
Date: Mon, 23 Jul 2018 17:16:35 +0000
Message-ID: <43757.c407133851@nixpkgs.nixlore.dev>
In-Reply-To: <43757@nixpkgs.nixlore.dev>
References: <43757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-407133851
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a step further, adding my user to the `video` group, brings me further in executing Kwin. So this means, it is really a permission problem. I thought that `logind` should be responsible for setting up the correct permissions...
However, KWin still does not work as expected, the screen seems to not refresh.
