From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor, ffmpeg -> ffmpeg-full & add ffmpeg (minimal)
Date: Sat, 04 Apr 2015 04:06:26 +0000
Message-ID: <7160.c89497292@nixpkgs.nixlore.dev>
In-Reply-To: <7160@nixpkgs.nixlore.dev>
References: <7160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7160#issuecomment-89497292
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I expect most packages only need a light version. This not only reduces the closure of the output, but also build-time closure, which may simplify some rebuilds nontrivially.

This won't allow using extra features with older ffmpeg versions &ndash; we'll see in future if that's needed or not. Of course, not having to maintain support for it seems good, if we can avoid it.
