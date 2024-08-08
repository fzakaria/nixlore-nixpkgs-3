From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A way to clean up unnecessary generations as a part of nixos-rebuild should be provided
Date: Thu, 08 Aug 2024 15:02:15 +0000
Message-ID: <26333.c2276050718@nixpkgs.nixlore.dev>
In-Reply-To: <26333@nixpkgs.nixlore.dev>
References: <26333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26333#issuecomment-2276050718
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're looking for `boot.loader.*.configurationLimit`: https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=configurationLimit
