From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux (and possibly others): missing man-pages when installed via nix-shell
Date: Tue, 09 May 2017 20:40:35 +0000
Message-ID: <25483.c300294658@nixpkgs.nixlore.dev>
In-Reply-To: <25483@nixpkgs.nixlore.dev>
References: <25483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25483#issuecomment-300294658
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I can't reproduce the error, but that seems to be due to an impurity. Even with 
```
nix-shell -p tmux man less --pure
```
I get the man pages, so it somehow still seems to find the ones that I've installed.
