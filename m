From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 16:58:25 +0000
Message-ID: <36669.c371873236@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-371873236
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change, could it still happen that a package builds in the sandbox on my machine but sometimes fails on Hydra? Whatever solution we choose should produce consistent results.
