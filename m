From: "mhgue" <mhgue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Tue, 16 Aug 2022 06:24:59 +0000
Message-ID: <36392.c1216198402@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1216198402
X-GitHub-Login: mhgue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with black screen and a single line ending on `[drm] *ERROR* failed to enable link training` on a LENOVO Ideapad S530 running Ubuntu 22.04.1 LTS with Kernel 5.15.0-46-generic. Occurred during a restart caused by system update. See
- [askubuntu](https://askubuntu.com/questions/1343805/failed-to-enable-link-training-when-resuming-from-suspend) without answer.
- [freedesktop](https://gitlab.freedesktop.org/drm/intel/-/issues/3238) without answer
- [NixOS/nixpkgs](https://github.com/NixOS/nixpkgs/issues/36392)

Seems to be a common problem under different boundary conditions.
