From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfs: init at 0.2.5.
Date: Mon, 06 Jul 2015 09:05:33 +0000
Message-ID: <8659.c118780008@nixpkgs.nixlore.dev>
In-Reply-To: <8659@nixpkgs.nixlore.dev>
References: <8659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8659#issuecomment-118780008
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no problem currently. But versions of gitfs work with specific versions of pygit2 (and libgit2). So if pygit2 is upgraded in future, this gitfs might not build. Hence, the constraints of versions.
