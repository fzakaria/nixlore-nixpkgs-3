From: "elmarx" <elmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.bash.enableCompletion breaks nix-shell
Date: Sun, 11 Nov 2018 17:38:08 +0000
Message-ID: <14172.c437689130@nixpkgs.nixlore.dev>
In-Reply-To: <14172@nixpkgs.nixlore.dev>
References: <14172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14172#issuecomment-437689130
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce, so it seems it's fixed.
Since 80b6513fbf5789ff0208c19a89bae49df2b503ad bashCompletion is even on by default, so if this bug would still be present, it would probably affect a lot more users now.
So, IMO this issue should be closed.
