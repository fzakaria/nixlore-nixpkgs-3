From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Mon, 27 Apr 2020 18:57:10 +0000
Message-ID: <46603.c620170372@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-620170372
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing git first seems to be the workaround. You could also install it globally on your system, in the nixos config.
