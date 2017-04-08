From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove duplicate `wrapperDir` PATH addition
Date: Sat, 08 Apr 2017 15:20:38 +0000
Message-ID: <24703.c292724608@nixpkgs.nixlore.dev>
In-Reply-To: <24703@nixpkgs.nixlore.dev>
References: <24703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24703#issuecomment-292724608
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0xABAB <notifications@github.com> writes:

> @oxij What would happen if there was a space? (This is a rhetorical question, since you clearly have no idea how to write a shell script. Oh, and for the love of $DEITY, please *test* your code before you say more stupid things.)

I expected it to perform normal substitution like

X="echo test"
$X

does in bash. But it doesn't. It most certainly did the last time I
checked in 1998 on RedHat. I'm not complaining, though. F*ck
substitutions like that.
