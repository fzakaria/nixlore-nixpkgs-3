From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Help Center" not working
Date: Sun, 23 Sep 2018 05:02:42 +0000
Message-ID: <46539.c423792205@nixpkgs.nixlore.dev>
In-Reply-To: <46539@nixpkgs.nixlore.dev>
References: <46539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46539#issuecomment-423792205
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like meinproc is missing:

https://github.com/KDE/khelpcenter/blob/52d683a3d75725f27b3179c751a000eb8535046f/toc.cpp#L152
