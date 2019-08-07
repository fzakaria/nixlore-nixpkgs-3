From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.jug: 1.6.7 -> 1.6.8
Date: Wed, 07 Aug 2019 09:40:48 +0000
Message-ID: <66078.c519023311@nixpkgs.nixlore.dev>
In-Reply-To: <66078@nixpkgs.nixlore.dev>
References: <66078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66078#issuecomment-519023311
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer This is an issue with numpy 1.17.0 (which should be gone in 1.17.1, when that gets released). In the meanwhile, Jug 1.6.9 (just uploaded to pypi) introduces a hack to get around this limitation.
