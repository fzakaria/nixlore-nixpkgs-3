From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nvidia drivers update
Date: Sun, 23 Nov 2014 11:14:49 +0000
Message-ID: <5070.c64114419@nixpkgs.nixlore.dev>
In-Reply-To: <5070@nixpkgs.nixlore.dev>
References: <5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-64114419
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would for simplicity name the 340.xx branch 'legacy340' instead of 'long-lived-branch', it will only cause more confusion having different naming schemes.

Yes, legacy branches are a slightly different matter. The current long-lived branch is also becoming another new legacy branch (as announced in https://devtalk.nvidia.com/default/topic/766018/unix-graphics-announcements-and-news/). AFAIK that's just a temporary situation, and nvidia always provided "short" and "long" branches in addition to the "legacy" ones.

I don't expect us wanting to change the builders for legacy branches, so the policy of just copying the directory is probably better than trying to keep one builder that can handle all versions.
