From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 19.05.5.1 -> 20.02.4.1
Date: Wed, 05 Aug 2020 00:05:07 +0000
Message-ID: <81606.c668890569@nixpkgs.nixlore.dev>
In-Reply-To: <81606@nixpkgs.nixlore.dev>
References: <81606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81606#issuecomment-668890569
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds reasonable.  I'd also be OK marking `pyslurm` as broken for the meanwhile until upstream supports it.  Not ideal, but users who still want it can pin/patch in overlays.
