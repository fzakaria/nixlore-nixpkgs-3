From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunique: Get it to compile with gcc 4.8.
Date: Tue, 02 Jul 2013 05:58:22 +0000
Message-ID: <706.c20328015@nixpkgs.nixlore.dev>
In-Reply-To: <706@nixpkgs.nixlore.dev>
References: <706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/706#issuecomment-20328015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's interesting that libunique builds for me even without this patch on current stdenv-updates (73183e5c, x86_64-linux). Are you sure it's needed?

The license is BSD-like, you can read it https://github.com/NixOS/nixpkgs/blob/master/COPYING. AFAIK you can't contribute to the repo under another license.
