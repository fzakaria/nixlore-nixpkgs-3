From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octoprint fails on 19.09 due to aiohttp-3.5.4 being incompatible with python2.7
Date: Sat, 02 Nov 2019 22:32:55 +0000
Message-ID: <71940.c549087135@nixpkgs.nixlore.dev>
In-Reply-To: <71940@nixpkgs.nixlore.dev>
References: <71940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71940#issuecomment-549087135
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just backported the fix to the release channel.  Octoprint is now building again.
