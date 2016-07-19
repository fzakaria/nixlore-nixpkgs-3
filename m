From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 08:06:52 +0000
Message-ID: <17083.c233560219@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233560219
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 to clarify, did you simply use `nix-prefetch-url` with the patch? `fetchpatch` transforms the source and so the hash will be different.
