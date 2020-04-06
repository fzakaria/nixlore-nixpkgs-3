From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: llvm9->llvm10
Date: Mon, 06 Apr 2020 05:53:57 +0000
Message-ID: <84096.c609580157@nixpkgs.nixlore.dev>
In-Reply-To: <84096@nixpkgs.nixlore.dev>
References: <84096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84096#issuecomment-609580157
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes almost no rebuilds, because `llvmPackages_latest` is almost never used in packages.
