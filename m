From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce for the kernel package in grsecurity.enable is a bit awkward
Date: Wed, 26 Apr 2017 15:54:00 +0000
Message-ID: <25246.c297456363@nixpkgs.nixlore.dev>
In-Reply-To: <25246@nixpkgs.nixlore.dev>
References: <25246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25246#issuecomment-297456363
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, the most pertinent differences between the stock and the xen variants are kernexec and uderef. The latter can be disabled at boot time, so if that's what keeping you from booting there is a way around it without switching kernels, fwiw.
