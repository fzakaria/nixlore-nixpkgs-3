From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: fix the wheel package
Date: Thu, 16 Jun 2016 09:19:58 +0000
Message-ID: <16267.c226432789@nixpkgs.nixlore.dev>
In-Reply-To: <16267@nixpkgs.nixlore.dev>
References: <16267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16267#issuecomment-226432789
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather have this declared in Nix file so each package can disable conflict detection. Otherwise each time we add a package to the whitelist, we rebuild all python packages.
