From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: Mark as broken on aarch64
Date: Mon, 03 Sep 2018 19:14:30 +0000
Message-ID: <46002.c418179747@nixpkgs.nixlore.dev>
In-Reply-To: <46002@nixpkgs.nixlore.dev>
References: <46002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46002#issuecomment-418179747
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These builds have been broken for a long time on aarch64.

I disagree, look at hydra history: https://hydra.nixos.org/job/nixpkgs/trunk/gitea.aarch64-linux/all

The last 2 attempts failed in a dependency, before that it looks fine. No reason to mark it broken.
