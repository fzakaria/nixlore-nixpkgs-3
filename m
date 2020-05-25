From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Mon, 25 May 2020 09:10:47 +0000
Message-ID: <88517.c633468825@nixpkgs.nixlore.dev>
In-Reply-To: <88517@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#issuecomment-633468825
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest when nix gets flakes to disable the command-not-found module and just use `nix-index` when enabled.
