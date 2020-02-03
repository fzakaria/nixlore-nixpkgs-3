From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building of nvidia driver fails with 'drm/drmP.h: No such file'
Date: Mon, 03 Feb 2020 23:10:12 +0000
Message-ID: <79189.c581663858@nixpkgs.nixlore.dev>
In-Reply-To: <79189@nixpkgs.nixlore.dev>
References: <79189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79189#issuecomment-581663858
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing the `unstable` channel from `nix-channels` and rebuild but it seems to build exactly the same version of `nvidia-x11`, which is `440.44-5.5`. Maybe I'm missing something.

I might add that this blocks installing anything new on my system. Is there some way to make it use the currently working version of `nvidia-x11` and add the new things I want to the system?
