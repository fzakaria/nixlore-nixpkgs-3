From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: refactor and add git version
Date: Tue, 10 Feb 2015 18:53:56 +0000
Message-ID: <6213.c73759143@nixpkgs.nixlore.dev>
In-Reply-To: <6213@nixpkgs.nixlore.dev>
References: <6213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6213#issuecomment-73759143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, OK, let's have it.

As for darwin, standard builds are not cross-built, but I see our libvpx didn't have dawin in meta.platforms for quite some time now. If some want it, they'll have to fix it.

The rebuild impact doesn't look too big: mainly some ffmpeg users, including whole KDE.
