From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.janome: 0.6.0 -> 0.6.1
Date: Fri, 01 Jan 2027 04:19:49 +0000
Message-ID: <610045.c8272904702@nixpkgs.nixlore.dev>
In-Reply-To: <610045@nixpkgs.nixlore.dev>
References: <610045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610045#issuecomment-8272904702
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requesting a review explicitly since there is some security impact. It isn't a particularly large risk, but tauon does fetch lyric files from third parties and run them through janome, so it's still relevant.
