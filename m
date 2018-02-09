From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Freeplane: init at 1.6.13
Date: Fri, 09 Feb 2018 16:06:17 +0000
Message-ID: <34752.c364476970@nixpkgs.nixlore.dev>
In-Reply-To: <34752@nixpkgs.nixlore.dev>
References: <34752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34752#issuecomment-364476970
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error you see here, is related to the fact, that gradle tries to download something.
Network access is not allowed in nix sandboxes are enabled because of reproducible builds.
