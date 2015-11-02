From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Mon, 02 Nov 2015 11:25:48 +0000
Message-ID: <6652.c152992988@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-152992988
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd prefer to address this particular problem by holding to the agreement that master should **not** get any mass-rebuild changes (before binaries are available). Note: currently, that seems unfeasible for darwin due to Hydra being severely underpowered on that platform, but those mass rebuilds are often independent.
