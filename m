From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Thu, 21 May 2020 14:09:24 +0000
Message-ID: <88517.c632107322@nixpkgs.nixlore.dev>
In-Reply-To: <88517@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#issuecomment-632107322
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of ways I can think of:

a) encourage users to display it: `Command 'foo' not found. Run nix-index to propose how to install it.`

b) hook into user profiile generation and run it then, like we do for some things that already depend on whole profile
