From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra can't evaluate nixos:trunk-combined
Date: Tue, 16 Jul 2019 19:10:28 +0000
Message-ID: <64929.c511947118@nixpkgs.nixlore.dev>
In-Reply-To: <64929@nixpkgs.nixlore.dev>
References: <64929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64929#issuecomment-511947118
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, I miscalculated... 134 is probably `abort()` (e.g. via assert).
