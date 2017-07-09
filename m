From: "MoritzMaxeiner" <MoritzMaxeiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pbkbfd: Use getdelim instead of fgets
Date: Sun, 09 Jul 2017 14:38:50 +0000
Message-ID: <27258.c313923818@nixpkgs.nixlore.dev>
In-Reply-To: <27258@nixpkgs.nixlore.dev>
References: <27258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27258#issuecomment-313923818
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use NixOS/nixpkgs anymore, so feel free do do what you want, but with regards to your claim that it should not use "brittle" C functions: you have to substantiate such claims, i.e. prove what supposedly makes `fgets` (which has well defined behaviour) "brittle" in this specific context.

@0xABAB
