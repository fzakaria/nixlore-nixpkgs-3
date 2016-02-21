From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.19.6 -> 0.19.7
Date: Sun, 21 Feb 2016 08:29:29 +0000
Message-ID: <13145.c186775213@nixpkgs.nixlore.dev>
In-Reply-To: <13145@nixpkgs.nixlore.dev>
References: <13145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13145#issuecomment-186775213
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I think it's OK for now to let it use bundled libxml. I think this gettext+XML stuff is all used only during build-time anyway.
