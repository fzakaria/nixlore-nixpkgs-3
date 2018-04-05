From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 390.25 -> 390.48
Date: Thu, 05 Apr 2018 10:38:39 +0000
Message-ID: <38454.c378893386@nixpkgs.nixlore.dev>
In-Reply-To: <38454@nixpkgs.nixlore.dev>
References: <38454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38454#issuecomment-378893386
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on: https://devtalk.nvidia.com/default/topic/1030082/linux/kernel-4-16-rc1-breaks-latest-drivers-unknown-symbol-swiotlb_map_sg_attrs-/post/5243252/#5243252

I would assume that we can apply the patch unconditionally.
