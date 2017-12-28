From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: add NIX_CHROOTENV_PATH, use UnionFS instead of bind mounts
Date: Thu, 28 Dec 2017 17:29:23 +0000
Message-ID: <33140.c354324604@nixpkgs.nixlore.dev>
In-Reply-To: <33140@nixpkgs.nixlore.dev>
References: <33140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33140#issuecomment-354324604
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, seemingly Linux has never merged UnionFS or aufs. Falling back to OverlayFS.
