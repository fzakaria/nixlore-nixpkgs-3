From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia proprietary legacy driver 304 fails on nixos-rebuild
Date: Wed, 31 May 2017 12:31:45 +0000
Message-ID: <26250.c305174692@nixpkgs.nixlore.dev>
In-Reply-To: <26250@nixpkgs.nixlore.dev>
References: <26250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26250#issuecomment-305174692
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: it's i686 NixOS.  ~~I wonder if we have a bug that we don't setup `/run/opengl-driver-32` in that case...~~ EDIT: no, the code seems OK.
