From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.117.0 -> 0.118.0
Date: Wed, 30 Dec 2026 19:44:16 +0000
Message-ID: <609102.c8232586650@nixpkgs.nixlore.dev>
In-Reply-To: <609102@nixpkgs.nixlore.dev>
References: <609102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609102#issuecomment-8232586650
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `eval::eval_rendered_matches::*` tests work properly since https://github.com/nushell/nushell/pull/19045, could you remove them from `skippedTests` too?
