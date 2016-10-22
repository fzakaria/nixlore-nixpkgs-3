From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPU frequency is always pushed at max on NixOS
Date: Sat, 22 Oct 2016 05:44:33 +0000
Message-ID: <19757.c255509278@nixpkgs.nixlore.dev>
In-Reply-To: <19757@nixpkgs.nixlore.dev>
References: <19757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19757#issuecomment-255509278
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, its just the cpufreq scaling governor is set to powersave on Ubuntu, but to performance on NixOS.
Closing, sorry for the noise.
