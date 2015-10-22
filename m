From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam Aberoth libGL problem
Date: Thu, 22 Oct 2015 05:10:25 +0000
Message-ID: <10526.c150109196@nixpkgs.nixlore.dev>
In-Reply-To: <10526@nixpkgs.nixlore.dev>
References: <10526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10526#issuecomment-150109196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you are running a 32-bit game: have you set `hardware.opengl.driSupport32Bit = true;`? (I'm assuming 64-bit NixOS.) Without that option you won't get 32-bit libGL.
