From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Wed, 30 Dec 2026 23:33:12 +0000
Message-ID: <570131.c8238103359@nixpkgs.nixlore.dev>
In-Reply-To: <570131@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#issuecomment-8238103359
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230233312.6DmpWcYxY1e-IamSLjyf89lbUv0FcremqOATmdMDk8g@z>

> we should probably add /.rw-etc to pathsNeededForBoot

Ah true - I've got it declared in my own config's `fileSystems."/.rw-etc"` settings and the test in this PR anyway and the fix wouldn't work without it. Will make that commit 👍
