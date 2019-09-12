From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gtk3.setupHook: clear icon-theme.cache in preFixup
Date: Thu, 12 Sep 2019 15:45:48 +0000
Message-ID: <68552.c530886589@nixpkgs.nixlore.dev>
In-Reply-To: <68552@nixpkgs.nixlore.dev>
References: <68552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68552#issuecomment-530886589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/worldofpeace/nixpkgs/commit/bffc3be10942415be5770805a64d0d09f2a36e05 looks good. Maybe preserve `# shellcheck shell=bash` in `drop-icon-theme-cache.sh`.
