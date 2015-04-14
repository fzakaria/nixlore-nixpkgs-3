From: "waaaaargh" <waaaaargh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add vmtest for sudo.
Date: Tue, 14 Apr 2015 14:47:11 +0000
Message-ID: <6721.c92887497@nixpkgs.nixlore.dev>
In-Reply-To: <6721@nixpkgs.nixlore.dev>
References: <6721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6721#issuecomment-92887497
X-GitHub-Login: waaaaargh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the bug occurred when running the test in the PR from a nix installation on ubuntu and arch linux when the `/nix` folder and its contents are not actually owned by `root`. Testing if `sudo` works for non-root users makes sense from a global perspective.

I will add this as soon as I get a chance.
