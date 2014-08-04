From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: revert to sysconfdir=/etc. Closes #3453
Date: Mon, 04 Aug 2014 20:58:43 +0000
Message-ID: <3461.c51116687@nixpkgs.nixlore.dev>
In-Reply-To: <3461@nixpkgs.nixlore.dev>
References: <3461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3461#issuecomment-51116687
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't notice the nixos staging jobset (only nixpkgs one). There are mostly tests, but the X-related will do nontrivial rebuild on the older revision.
