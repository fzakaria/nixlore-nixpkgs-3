From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: Cannot load kernel modules
Date: Wed, 11 Oct 2017 16:10:22 +0000
Message-ID: <30316.c335862621@nixpkgs.nixlore.dev>
In-Reply-To: <30316@nixpkgs.nixlore.dev>
References: <30316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30316#issuecomment-335862621
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want, please consider changing linux-hardened-config as well. I'm fairly sure randstruct is nearly useless for distro kernels. I enabled it "just because" but if it has usability problems there's no reason to keep it in. A potential improvement for the future is to make the kernel package set take a seed value as a parameter ...
