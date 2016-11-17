From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc.withPackages: amend the derviation name
Date: Thu, 17 Nov 2016 15:11:41 +0000
Message-ID: <20463.c261272220@nixpkgs.nixlore.dev>
In-Reply-To: <20463@nixpkgs.nixlore.dev>
References: <20463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20463#issuecomment-261272220
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is most likely to happen when people create a `ghcWithPackages` derivation and try to use it like a normal compiler, i.e. passing it to the generic builder as `ghc`.
