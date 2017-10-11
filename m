From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Wed, 11 Oct 2017 21:11:48 +0000
Message-ID: <30188.c335949868@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-335949868
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect build-time mesa to make basically no difference.  It's mainly important what you get into `/run/opengl-driver*` (i.e. `mesa_drivers`), what kernel you have, and what X driver you have (`xf86-video-**`).
