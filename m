From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: CONFIG_HIDRAW=y
Date: Sun, 03 May 2020 08:48:46 +0000
Message-ID: <86598.c623076558@nixpkgs.nixlore.dev>
In-Reply-To: <86598@nixpkgs.nixlore.dev>
References: <86598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86598#issuecomment-623076558
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not be a regression, I'm just building the unmodified arm64 4.4 kernel to compare (and the fact that it wasn't in the cache is a strong suggestion that it's broken anyway). In that case I'd be all for merging this.
