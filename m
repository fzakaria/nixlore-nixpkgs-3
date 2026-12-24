From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renode-bin, renode-unstable-bin: remove
Date: Thu, 24 Dec 2026 12:28:24 +0000
Message-ID: <600583.c8032896111@nixpkgs.nixlore.dev>
In-Reply-To: <600583@nixpkgs.nixlore.dev>
References: <600583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600583#issuecomment-8032896111
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds @NickCao @gepbird you merged most of the recent renode and renode-bin PRs (#593577, #566303, #573767, #566308). Can one of you take a look at this removal?

The source-built `renode` and `renode-unstable` now cover the binary packages. `renode-bin` and `renode-unstable-bin` become `warnAlias` entries that point to them. The latest head (74c0137) also bumps `renode-unstable` to 1.17.1-unstable-2026-12-23, which has the STM32C5_RCC model that renode-dts2repl needs. nixpkgs-review passed on x86_64-linux.

@znaniye the rebase and the `renode-unstable` bump came after your approval. Can you approve again?
