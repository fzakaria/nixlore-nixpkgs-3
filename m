From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Sat, 02 May 2020 12:36:40 +0000
Message-ID: <80198.c622947154@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-622947154
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `displayManager.startx = enable` and I use options to `startx`. BUT, I don't expect them to be embedded in the file `$(which startx)`. Which makes sense IMO, because that's the whole point of using this "display manager" - you handle it your self. #80272 strives to fix your issue here but personally I see no need for a change.
