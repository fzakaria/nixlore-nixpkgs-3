From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Sun, 18 Sep 2016 23:24:15 +0000
Message-ID: <16391.c247889862@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-247889862
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr My understanding is that we cannot do that because that URL will become version 3.22 as soon as it is released, and then our build will be broken.

Are we able to update the archives on http://lipa.ms.mff.cuni.cz/~cunav5am/nix/texlive-2016 to a newer version? If so, there's the solution.
