From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Fix build issue when inside VM and CPU is undetected
Date: Sun, 11 Dec 2016 23:18:33 +0000
Message-ID: <21016.c266316202@nixpkgs.nixlore.dev>
In-Reply-To: <21016@nixpkgs.nixlore.dev>
References: <21016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21016#issuecomment-266316202
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bringing this issue to my attention! I refactored the Nix expression in #21055 so that `TARGET` is always set, which should fix the issue you encountered.
