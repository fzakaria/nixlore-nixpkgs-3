From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxHeadless: Fix build
Date: Sun, 02 Jun 2019 09:38:15 +0000
Message-ID: <62393.c498015329@nixpkgs.nixlore.dev>
In-Reply-To: <62393@nixpkgs.nixlore.dev>
References: <62393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62393#issuecomment-498015329
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp thanks for the PR!

I'm a bit confused however, from my understanding, the virtualbox vm tests should set `virtualisation.virtualbox.headless = true;`, which should cause a headless virtualbox to be used - so we should have run into this bug already.

@ambrop72, any ideas?
