From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on BananaPi M1: Failing to build packages
Date: Sun, 02 Jul 2017 16:22:05 +0000
Message-ID: <27052.c312501648@nixpkgs.nixlore.dev>
In-Reply-To: <27052@nixpkgs.nixlore.dev>
References: <27052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27052#issuecomment-312501648
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to run that `tar` command manually and report back the same data?

Also run this report continuously in a loop while nix tries to install hello.

I fully expect that it will show some resource exhaustion somewhere.
