From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: docker-19.03.2: 1 advisory
Date: Thu, 23 Jan 2020 21:59:50 +0000
Message-ID: <73625.c577897247@nixpkgs.nixlore.dev>
In-Reply-To: <73625@nixpkgs.nixlore.dev>
References: <73625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73625#issuecomment-577897247
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runc is fixid as of version 1.0.0-rc9, see https://github.com/opencontainers/runc/releases/tag/v1.0.0-rc9, in unstable since https://github.com/NixOS/nixpkgs/commit/ed633cb994cb28c346e528f4892fd812ca977aab#diff-ead8893876b0b540e23f01bb2661d090 in release since https://github.com/NixOS/nixpkgs/commit/92ab741f1cf2df3cd0efb08db000ce1ab007afce#diff-ead8893876b0b540e23f01bb2661d090

The corresponding  docker updates (see https://github.com/docker/docker-ce/commit/31d684a683832e068a6ecab70e5213fd30937ccd)  in unstable/stable are https://github.com/NixOS/nixpkgs/commit/31d2d5a382262f40c728216047b46ee68e8cd85c#diff-7eb1506cdd2e993fea63f74a11fbc75b and https://github.com/NixOS/nixpkgs/commit/7572786449ca180da849284263a75702ba287e05#diff-7eb1506cdd2e993fea63f74a11fbc75b
