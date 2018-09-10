From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable parallel building
Date: Mon, 10 Sep 2018 08:54:54 +0000
Message-ID: <46406.c419838650@nixpkgs.nixlore.dev>
In-Reply-To: <46406@nixpkgs.nixlore.dev>
References: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406#issuecomment-419838650
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did build the entire rebuild on one of my machines during the last day. It finished some time this morning. `rustc` was compiled without any visible issue. I had a load of around 48 to 600 during the entire process.

I also just build `rust` on it's own again. I think we should give this a try. None of us able to produce an error and if hydra does we are doing something wrong...
