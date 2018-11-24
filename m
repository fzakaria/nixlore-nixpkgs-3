From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Sat, 24 Nov 2018 11:48:45 +0000
Message-ID: <50959.c441362240@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441362240
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 that is right, it won't be removed until its a complete replacement. There is an increasing push in that direction currently though. One of the reasons is that nobody wants to port the sage notebook to python3 and python3 compatibility is planned soon-ish (given the [deadline](https://pythonclock.org/)).

Reopening because the matplotlib issue is still around, even though there is a workaround.
