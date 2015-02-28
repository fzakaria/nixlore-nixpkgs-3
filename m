From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: refactor to generic
Date: Sat, 28 Feb 2015 10:48:03 +0000
Message-ID: <6602.c76521116@nixpkgs.nixlore.dev>
In-Reply-To: <6602@nixpkgs.nixlore.dev>
References: <6602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6602#issuecomment-76521116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently I added all possible branches, however I don't intend for them to be added.

I was just about to point out that having 15+ ffmpeg versions seems pointless. As before, I'd just keep the latest branch and any with an explicit reference (typically due to particular packages not ported to newer ffmpeg branches).
