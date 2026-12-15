From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Tue, 15 Dec 2026 19:12:11 +0000
Message-ID: <587988.c7746705515@nixpkgs.nixlore.dev>
In-Reply-To: <587988@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#issuecomment-7746705515
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215191211.Fbk4AbjQwhrYXUcz1YnlP1iHOyBOOIYMPA8oY5hhSnI@z>

> My only question is: is it worth it ?

@Djabx, not sure actually, I'm kinda new contrubuting to nixpkgs. I just thought that bringing software for the official repo would be a good goal to make it more easily found and more trustful for the users, on the premise that the less exceptions the better.

Also, more review can be useful and forces following more strictly the nix way. Numtide package uses fhs and runs Claude Code inside bubblewrap what causes some issues, while this packaging overrides hardcoded paths needing neither of those.

And it has required little maintenance since I packaged, apart from the automated bumps.
