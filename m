From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC media player 2.2.8 Vulnerable to Arbitrary Code Execution (CVE-2018-11529)
Date: Thu, 12 Jul 2018 13:01:52 +0000
Message-ID: <43307.c404504337@nixpkgs.nixlore.dev>
In-Reply-To: <43307@nixpkgs.nixlore.dev>
References: <43307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43307#issuecomment-404504337
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was quite a bit of work that went into packaging vlc3 but that should basically be just 2 commits that need backporting. The main thing is qt4 -> qt5. I'd argue that something as exposed as a media player should always be updated to the latest. It's really in the same category as browsers IMHO.
