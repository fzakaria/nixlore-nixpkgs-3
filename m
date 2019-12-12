From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Thu, 12 Dec 2019 04:05:18 +0000
Message-ID: <75079.c564840611@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-564840611
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that PyTorch with CUDA doesn’t literally use OpenGL, but it uses the same symlink mechanism configured by the `hardware.opengl.enable` option to expose `libcuda`. Perhaps the option could be given a more accurate name or an alias or better documentation.
