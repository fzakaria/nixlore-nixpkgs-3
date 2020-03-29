From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable Creative Soundblaster DSP loading
Date: Sun, 29 Mar 2020 08:35:39 +0000
Message-ID: <83658.c605603719@nixpkgs.nixlore.dev>
In-Reply-To: <83658@nixpkgs.nixlore.dev>
References: <83658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83658#issuecomment-605603719
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Takashi applied the [patch](https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git/commit/?h=for-next&id=652bb5d8df4b3a79ed350db35cda12637e63efa7) to the sound tree to add `default y`. This can eventually be removed when all kernels default to `y`.
