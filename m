From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: fix download
Date: Fri, 27 Dec 2013 20:30:29 +0000
Message-ID: <1380.c31278833@nixpkgs.nixlore.dev>
In-Reply-To: <1380@nixpkgs.nixlore.dev>
References: <1380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1380#issuecomment-31278833
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker:
- AFAIK after mesa update (through x-updates merge a few days ago), there is a problem with current master version when building fgl_glxgears.
- The new version supports more kernels, newly including the default 3.10.

@iElectric: Hmm, a good idea. Even keeping the result is useless, when we can't distribute it, but catching errors would be great, at least for those few more important packages. @edolstra?
