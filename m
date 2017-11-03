From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11-stable: 384.90 -> 387.22
Date: Fri, 03 Nov 2017 07:36:08 +0000
Message-ID: <31148.c341637319@nixpkgs.nixlore.dev>
In-Reply-To: <31148@nixpkgs.nixlore.dev>
References: <31148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31148#issuecomment-341637319
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NIX_LDFLAGS` is due to 362ef377c8e5.  IIRC we had problems with finding some libraries during runtime; @abbradar might remember more details.
