From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 6.4.0RC6 -> 7.0.1
Date: Wed, 21 Oct 2015 13:48:09 +0000
Message-ID: <9931.c149901447@nixpkgs.nixlore.dev>
In-Reply-To: <9931@nixpkgs.nixlore.dev>
References: <9931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9931#issuecomment-149901447
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for your effort @vbgl !
Your nix expression compiles fine, however `subversion` and a `gcc` are missing as run-time dependencies on my system.
Unfortunately I wasn't able to call `Grass` geo-algorithms from `QGis`, but that's not a blocking issue.
