From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc doesn't build on unstable
Date: Sun, 07 Jan 2018 12:53:54 +0000
Message-ID: <33463.c355820910@nixpkgs.nixlore.dev>
In-Reply-To: <33463@nixpkgs.nixlore.dev>
References: <33463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33463#issuecomment-355820910
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill: Thank you! I'll close this issue then. Incidentally, Arch folks also compile with `--enable-glx`: https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/tigervnc Curiously, they don't seem to have `--enable-composite`. I wonder whether their build is therefore broken as well.
