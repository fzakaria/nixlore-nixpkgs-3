From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: add version with gc64 enabled
Date: Mon, 20 Jan 2020 14:28:36 +0000
Message-ID: <77800.c576298788@nixpkgs.nixlore.dev>
In-Reply-To: <77800@nixpkgs.nixlore.dev>
References: <77800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576298788
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me.  @Quiark: you didn't have any specific use case for explicit `luajit_2_1_gc64`, right?  One difference is that it would be built on Hydra (x86_64 version with gc64), but this by itself is cheap to build anyway.
