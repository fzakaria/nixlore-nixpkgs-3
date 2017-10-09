From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Mon, 09 Oct 2017 13:04:35 +0000
Message-ID: <30188.c335151809@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-335151809
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I am trying `mesa-17.2.2` now. I tried `xf86-video-amdgpu-1.4.0` by itself, but that made the problem worse: instead of X hanging, now my system hard-locks when starting X.
