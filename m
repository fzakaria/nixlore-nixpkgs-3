From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Thu, 04 Mar 2021 02:26:33 +0000
Message-ID: <71554.c790235251@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-790235251
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[steam.txt](https://github.com/NixOS/nixpkgs/files/6080456/steam.txt)
So I'm just realizing it's unable to find some of the library paths as it is using the traditional paths and this is NixOS..... What's the best way to fix this as even some of the scripts point to `/bin/bash`
