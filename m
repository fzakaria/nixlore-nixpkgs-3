From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: fixing segfaults, by updating ffmpeg to 1.2.3 and vlc to 2.0.8a
Date: Mon, 16 Sep 2013 05:45:30 +0000
Message-ID: <972.c24489935@nixpkgs.nixlore.dev>
In-Reply-To: <972@nixpkgs.nixlore.dev>
References: <972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/972#issuecomment-24489935
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Correct, **cairo** is in Requires section of its pkgconfig file, so everyone using librsvg needs cairo to even detect librsvg support.
- I even reported this **vlc** bug upstream https://trac.videolan.org/vlc/ticket/9388, but it seems OK now.

Pushed, thanks a lot!
