From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 20 Dec 2019 01:58:09 +0000
Message-ID: <54150.c567754633@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-567754633
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: Per-value locks and mass-lock tedium: In the unlikely event that many locks are needed this seems easy enough to handle with `mapAttrs (_: v: { value = v; lock = true; })`
