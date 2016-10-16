From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Sun, 16 Oct 2016 08:00:04 +0000
Message-ID: <19309.c254033224@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-254033224
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: I think that should be solved by using `pythonSmall` for anything needed during bootstrapping, as that one is without X, tcl and tk. EDIT: we should probably switch all those packages to it regardless of platform.
