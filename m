From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 15 Dec 2026 02:12:58 +0000
Message-ID: <575192.c7720838211@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-7720838211
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added a note to the Wiki on [Packaging out-of-tree modules](https://wiki.nixos.org/wiki/Linux_kernel#Packaging_out-of-tree_kernel_modules) about overriding installTargets to `modules_install`, which is what most people seem to be doing here. This is also what worked for me but feel free to correct or update with more info
