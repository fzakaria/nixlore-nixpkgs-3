From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix commands randomly giving "error: opening file '[': No such file or directory"
Date: Fri, 20 Jul 2018 18:06:22 +0000
Message-ID: <43796.c406682287@nixpkgs.nixlore.dev>
In-Reply-To: <43796@nixpkgs.nixlore.dev>
References: <43796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43796#issuecomment-406682287
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this problem on a recent 18.03 system (18.03.132821.56fad146a12).

Please verify that the problem is still present in recent builds.

If yes: please try to locate where in the activation script (?) the error message comes from.
