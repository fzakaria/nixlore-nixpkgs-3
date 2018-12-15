From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages: 5 -> 7 on Linux, keep Darwin at 5 until fixed
Date: Sat, 15 Dec 2018 20:04:27 +0000
Message-ID: <49402.c447594306@nixpkgs.nixlore.dev>
In-Reply-To: <49402@nixpkgs.nixlore.dev>
References: <49402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49402#issuecomment-447594306
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have to disable (libxml?) on darwin, or just by default to avoid bootstrapping problems.
