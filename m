From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCC: darwin support
Date: Mon, 20 Jun 2016 17:03:36 +0000
Message-ID: <16355.c227204331@nixpkgs.nixlore.dev>
In-Reply-To: <16355@nixpkgs.nixlore.dev>
References: <16355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16355#issuecomment-227204331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `builder.sh` change causes stdenv rebuild on Linux, so this shouldn't go directly to master.
