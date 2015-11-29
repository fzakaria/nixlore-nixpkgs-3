From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsbabel: fix build for i686
Date: Sun, 29 Nov 2015 10:15:57 +0000
Message-ID: <11322.c160397189@nixpkgs.nixlore.dev>
In-Reply-To: <11322@nixpkgs.nixlore.dev>
References: <11322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11322#issuecomment-160397189
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, you don't need virtualization for this. You can just use the attribute `pkgsi686Linux.gpsbabel`, for example. (It builds for me now.)
