From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet: Merge nixpart -> blivet and pythonModules.blivet
Date: Sat, 15 Feb 2020 02:11:09 +0000
Message-ID: <78936.c586543264@nixpkgs.nixlore.dev>
In-Reply-To: <78936@nixpkgs.nixlore.dev>
References: <78936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78936#issuecomment-586543264
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001: The issue here is that nixpart 0.4 monkey-patches blivet, so we can't easily jump to the latest blivet version (which also has an entirely different API and is incompatible, not only when it comes to monkey patching). However updating the one included in `python-modules` should be fine.
