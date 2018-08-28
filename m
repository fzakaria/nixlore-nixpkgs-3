From: "kenogo" <kenogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Tue, 28 Aug 2018 13:05:52 +0000
Message-ID: <45662.c416576664@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-416576664
X-GitHub-Login: kenogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtjonar Thank you very much. The third example with `wrapGappsHook` now installs but the resulting `python-with-gtk` still returns the same error about missing typelib. The second example installs (after also adding `chmod +x $out/bin/python-with-gtk` and works, except for some reason python only starts interactively. So running `python-with-gtk program.py` gives me an interactive shell instead of launching the program...
