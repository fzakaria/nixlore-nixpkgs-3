From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-runtime: build using new Runtime build system
Date: Wed, 21 Oct 2015 08:50:27 +0000
Message-ID: <10498.c149824755@nixpkgs.nixlore.dev>
In-Reply-To: <10498@nixpkgs.nixlore.dev>
References: <10498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10498#issuecomment-149824755
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra filters by licenses, so it isn't possible to be wrong there as long as you specify a correct license. I remember Eelco was removing various games stuff, because Hydra is chronically out of disk space. In this case I think it's still relatively small and (arguably) more important than usual single game.
