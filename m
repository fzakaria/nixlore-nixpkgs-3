From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: 2.067.1 -> 2.070.2
Date: Thu, 12 May 2016 02:33:02 +0000
Message-ID: <15256.c218644132@nixpkgs.nixlore.dev>
In-Reply-To: <15256@nixpkgs.nixlore.dev>
References: <15256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15256#issuecomment-218644132
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the new dmd needs a d compiler to bootstrap, we can leave also this older version and use it for bootstrapping instead of a binary version.
