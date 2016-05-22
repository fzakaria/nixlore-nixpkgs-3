From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add pkgconfig as a runtime dependency
Date: Sun, 22 May 2016 11:47:25 +0000
Message-ID: <9604.c220828161@nixpkgs.nixlore.dev>
In-Reply-To: <9604@nixpkgs.nixlore.dev>
References: <9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9604#issuecomment-220828161
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The "dev" output wasn't split yet.
- Finding `pkg-config` executable isn't enough... one also needs to find the `*.pc` files.

See 73f1f5eb39 for details/implementation.
