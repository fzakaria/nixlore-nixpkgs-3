From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building of nvidia driver fails with 'drm/drmP.h: No such file'
Date: Tue, 04 Feb 2020 01:21:49 +0000
Message-ID: <79189.c581698026@nixpkgs.nixlore.dev>
In-Reply-To: <79189@nixpkgs.nixlore.dev>
References: <79189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79189#issuecomment-581698026
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expected if you're using NVIDIA's driver, not sure if it'll fix it but I'll put up a PR for `440.59`, though if it doesn't work, downgrade the kernel.
