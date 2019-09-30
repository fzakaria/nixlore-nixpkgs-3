From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Softmaker Office and FreeOffice
Date: Mon, 30 Sep 2019 09:57:57 +0000
Message-ID: <67775.c536491973@nixpkgs.nixlore.dev>
In-Reply-To: <67775@nixpkgs.nixlore.dev>
References: <67775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67775#issuecomment-536491973
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soft -1. Especially for packages without modules, getting them from the unstable channel should be fairly easy on 19.09 (e.g. `nix-env -f channel:nixos-unstable -iA freeoffice`). If there's a good reason why that won't work, you can convince me otherwise though :)
