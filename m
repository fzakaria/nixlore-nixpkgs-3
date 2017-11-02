From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barony: init at 2.0.5
Date: Thu, 02 Nov 2017 18:21:33 +0000
Message-ID: <25432.c341514354@nixpkgs.nixlore.dev>
In-Reply-To: <25432@nixpkgs.nixlore.dev>
References: <25432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25432#issuecomment-341514354
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream has now integrated my patch to allow setting a custom data dir, this can be made significantly smaller. However, not sure it should be integrated at all — it's got a fairly limited audience (just me, AFAIK) and I'm not sure additional stuff to maintain is what nixpkgs really needs…
