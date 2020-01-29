From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: 4.19 -> 5.4
Date: Wed, 29 Jan 2020 09:00:23 +0000
Message-ID: <78713.c579658881@nixpkgs.nixlore.dev>
In-Reply-To: <78713@nixpkgs.nixlore.dev>
References: <78713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78713#issuecomment-579658881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Intel GPU problems are relatively common with 5.4, I'm afraid (just by looking at a few of the tickets and this thread).  I don't know, it's hard to estimate the overall ratio of fixes vs. regressions... I can imagine adding a line into release notes that iGPU users might want to override version to 4.19 or something, unless upstream mitigates most of the regressions before our release.
