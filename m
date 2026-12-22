From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Tue, 22 Dec 2026 02:42:46 +0000
Message-ID: <604323.c7934724429@nixpkgs.nixlore.dev>
In-Reply-To: <604323@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#issuecomment-7934724429
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we switched zig.fetchDeps to extendMkDerivation in #605659, so if you rebase and drop the changes to zig/fetcher.nix, it should just work :D
