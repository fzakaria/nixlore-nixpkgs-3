From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.0.6 -> 1.1.0
Date: Sun, 31 Jan 2016 19:42:01 +0000
Message-ID: <12624.c177595749@nixpkgs.nixlore.dev>
In-Reply-To: <12624@nixpkgs.nixlore.dev>
References: <12624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12624#issuecomment-177595749
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have compiled qtpass with qtsvg locally but I still can't see the icons. Is there any build/config switch to force the use of qtsvg?

Your last update won't build because qtsvg is missing from the derivation's inputs (and as said before just adding it doesn't seem to be enough).
