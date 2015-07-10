From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crackxls: Fix build on staging
Date: Fri, 10 Jul 2015 18:55:08 +0000
Message-ID: <8530.c120493794@nixpkgs.nixlore.dev>
In-Reply-To: <8530@nixpkgs.nixlore.dev>
References: <8530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8530#issuecomment-120493794
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nixpkgs should use neither `-march=native` nor `-mtune=native` in the default setup, **especially** when it's also built on Hydra (and it is in this case).
