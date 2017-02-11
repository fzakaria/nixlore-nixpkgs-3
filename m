From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adding grub option to avoid #21830 to documentation
Date: Sat, 11 Feb 2017 11:29:57 +0000
Message-ID: <22659.c279138136@nixpkgs.nixlore.dev>
In-Reply-To: <22659@nixpkgs.nixlore.dev>
References: <22659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22659#issuecomment-279138136
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd simply reformulate it to mention `/boot`.  I suspect it might be common to e.g. just encrypt `/home` (my case).  EDIT: it's just a tiny nitpick, as the example is given for `/` so would require that option, and it shouldn't matter to specify it even if `/boot` isn't encrypted.
