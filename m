From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia building failure for linux 5
Date: Thu, 18 Jun 2020 10:01:35 +0000
Message-ID: <57062.c645917613@nixpkgs.nixlore.dev>
In-Reply-To: <57062@nixpkgs.nixlore.dev>
References: <57062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57062#issuecomment-645917613
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has long been solved.  5.0 kernels are gone and nvidia builds fine up to 5.6.  But nvidia will probably always lag behind a bit, e.g. currently it won't build with 5.7: https://github.com/NixOS/nixpkgs/issues/90459
