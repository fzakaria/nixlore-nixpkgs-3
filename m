From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Significant number of Haskell packages unnecessarily marked as broken in 19.03
Date: Mon, 29 Apr 2019 22:46:47 +0000
Message-ID: <59409.c487770127@nixpkgs.nixlore.dev>
In-Reply-To: <59409@nixpkgs.nixlore.dev>
References: <59409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59409#issuecomment-487770127
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti How do patches get created?  I think they may be causing some of the packages to get marked as broken when they are not.

For example, in unstable, `beam-core-0.8.0.0` is marked as broken.  However if you override it and set `broken=true; patches=[];` it builds just fine.
