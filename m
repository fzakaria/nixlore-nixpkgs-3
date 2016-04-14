From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5's new build hook breaks popular qmake pattern
Date: Thu, 14 Apr 2016 12:24:28 +0000
Message-ID: <14670.c209912691@nixpkgs.nixlore.dev>
In-Reply-To: <14670@nixpkgs.nixlore.dev>
References: <14670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14670#issuecomment-209912691
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so like you just do buildInputs = [ cmake ];, you could do the same with qmake.

Oh, I like this idea even better. Also, this way we can offload all that awful symlink-farm business from the `qtbase` setup hook into the `qmake` setup hook.
