From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linux: Backports linux kernel 4.17 to 18.03
Date: Mon, 09 Jul 2018 19:05:09 +0000
Message-ID: <43235.c403586944@nixpkgs.nixlore.dev>
In-Reply-To: <43235@nixpkgs.nixlore.dev>
References: <43235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43235#issuecomment-403586944
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right.  I even have an occasionally problematic Ryzen on 18.03 :-)  but I think I'm mostly hitting those compilation crashes and not the C-state problem.

- [x] the hardened config will need some cherry-picking: https://hydra.nixos.org/job/nixos/release-18.03/nixpkgs.linux_latest_hardened.x86_64-linux
