From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk fail (heap size error)
Date: Sat, 04 Aug 2018 10:17:36 +0000
Message-ID: <44354.c410439134@nixpkgs.nixlore.dev>
In-Reply-To: <44354@nixpkgs.nixlore.dev>
References: <44354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44354#issuecomment-410439134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless Hydra's evaluator is lacking physical RAM, I expect this would be fixed by using version with https://github.com/NixOS/nixpkgs/pull/43021
