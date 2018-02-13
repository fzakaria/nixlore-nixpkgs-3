From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Tue, 13 Feb 2018 00:50:50 +0000
Message-ID: <22357.c365114133@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-365114133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might be approaching a point where we could merge and leave the rest to the community &ndash; roughly 150 [build regressions on x86_64-linux](https://hydra.nixos.org/eval/1433051?filter=x86_64-linux&compare=1432644&full=#tabs-now-fail) (almost nothing tried on darwin yet).
