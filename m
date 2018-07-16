From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC media player 2.2.8 Vulnerable to Arbitrary Code Execution (CVE-2018-11529)
Date: Mon, 16 Jul 2018 00:54:52 +0000
Message-ID: <43307.c405131036@nixpkgs.nixlore.dev>
In-Reply-To: <43307@nixpkgs.nixlore.dev>
References: <43307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43307#issuecomment-405131036
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       not. Backporting master, I have kept the Qt5 default which builds just

Sounds good to me.

>       solution. (I could also have 2 commits, but I think they'd have to be
>       built together anyway).

Please have 2 separate commits even if they both need to be applied.
