From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.6.1 -> 2.10.9
Date: Mon, 03 Sep 2018 20:02:53 +0000
Message-ID: <45995.c418185706@nixpkgs.nixlore.dev>
In-Reply-To: <45995@nixpkgs.nixlore.dev>
References: <45995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45995#issuecomment-418185706
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This never built on darwin: https://hydra.nixos.org/job/nixpkgs/trunk/gede.x86_64-darwin/all
So please restrict to `platforms.linux` to get rid of another failure :smile:
