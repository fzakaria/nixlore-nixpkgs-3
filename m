From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: R: add needed inputs and flags
Date: Tue, 05 Jan 2016 21:47:16 +0000
Message-ID: <10623.c169143569@nixpkgs.nixlore.dev>
In-Reply-To: <10623@nixpkgs.nixlore.dev>
References: <10623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10623#issuecomment-169143569
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. Works for me. Darwin sandbox is currently broken in nix, so I cannot test this with it anymore. Also I haven't been able to check, why tzdata was required to fix test on Darwin sandbox, but was not necessary on Linux sandbox / chroot.
