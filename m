From: "jon-garmilla-dev" <jon-garmilla-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: 0.19.2 -> 0.20.0
Date: Mon, 14 Dec 2026 08:59:47 +0000
Message-ID: <601250.c7693079775@nixpkgs.nixlore.dev>
In-Reply-To: <601250@nixpkgs.nixlore.dev>
References: <601250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601250#issuecomment-7693079775
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, if you try: nix-shell -p  nix-update --run "nix-update --commit athens"  , as a result  it will give only a version change. I had the same thought the first time I saw it.
