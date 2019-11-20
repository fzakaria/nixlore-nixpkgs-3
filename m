From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Wed, 20 Nov 2019 13:38:56 +0000
Message-ID: <73804.c556007090@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-556007090
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know you said this isn't an optimus solution, but in the prime render offload solution, Turing GPUs should be able to completely power down after some power management tweaks.

Otherwise, I don't know if I remember it correctly, but from what I can recall I think that to use the GPUs for compute only purposes, they still need to be in the Xorg configuration, but they have to be explicitly configured to not be used for the display.
