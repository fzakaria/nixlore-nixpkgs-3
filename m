From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Sun, 07 Apr 2013 13:23:52 +0000
Message-ID: <445.c16015037@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-16015037
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build and run some packages: firefox, evince, vlc and lyx. No changes were needed and I encountered no errors (used just plain stdenv-updates with gcc48+PGO). Looks very good.
