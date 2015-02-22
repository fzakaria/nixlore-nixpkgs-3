From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mesa updates! 10.2.9 -> 10.4.4
Date: Sun, 22 Feb 2015 19:20:27 +0000
Message-ID: <6367.c75452219@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367#issuecomment-75452219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed the mesa updates, including a .5 bump (only tested it builds); and leaving the authorship with you, as it was mostly your work.

It's in staging now, included with some other mass-rebuild changes. My whole system built and runs fine (including KDE4, some Xfce and GNOME3 components), so I expect no further larger problems. I tested nouveau and nvidia to cover both mesa and non-mesa drivers.
