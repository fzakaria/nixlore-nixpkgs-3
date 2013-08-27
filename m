From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: add amd64 as additional target when on i686-linux
Date: Tue, 27 Aug 2013 15:25:10 +0000
Message-ID: <857.c23345298@nixpkgs.nixlore.dev>
In-Reply-To: <857@nixpkgs.nixlore.dev>
References: <857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/857#issuecomment-23345298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, well, this is a stdenv change, so it belongs to stdenv-updates instead of master. Currently it seems it won't take too long to stabilize stdenv-updates.

I see no reason against this. It's seems useless but harmless for people with 32-bit kernel.
