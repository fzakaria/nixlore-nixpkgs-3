From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.1.26 -> 5.2.0
Date: Wed, 22 Nov 2017 00:56:51 +0000
Message-ID: <31037.c346209649@nixpkgs.nixlore.dev>
In-Reply-To: <31037@nixpkgs.nixlore.dev>
References: <31037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31037#issuecomment-346209649
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this broke "vboxvideo" driver: https://github.com/NixOS/nixpkgs/issues/31889 as merge of this PR is contained in that user's upgrade range.
