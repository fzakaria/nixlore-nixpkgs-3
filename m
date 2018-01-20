From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Debian ucode update for CVE-2017-5715 (Spectre)
Date: Sat, 20 Jan 2018 13:00:59 +0000
Message-ID: <33563.c359169801@nixpkgs.nixlore.dev>
In-Reply-To: <33563@nixpkgs.nixlore.dev>
References: <33563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33563#issuecomment-359169801
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir Accoding to `spectre-meltdown-checker --no-sysfs` output, to actually protect user, microcode update alone is not enought, IBRS patches for kernel are also required, but these have not been mainlined yet, right?
