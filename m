From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 10 Aug 2018 16:15:20 +0000
Message-ID: <43795.c412131703@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-412131703
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like using UPX and not (re?)compressing is the best way to go for distributing static execs :)

@domenkozar 

Since you're using Haskell for everything else, you should definitely look at packaging with Arx. It's an alternative to UPX that is written in Haskell.
