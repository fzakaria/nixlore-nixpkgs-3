From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sun, 13 May 2018 06:59:55 +0000
Message-ID: <40407.c388605962@nixpkgs.nixlore.dev>
In-Reply-To: <40407@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#issuecomment-388605962
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that failure gets fixed when I revert your commit.  That's on master.  Curiously, here in this PR the build does not get broken (I tested that yesterday).  I'll try to fix master later today (in ~12h).
