From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xvfb-run: clean up and update package
Date: Thu, 28 Nov 2019 16:35:08 +0000
Message-ID: <74499.c559554967@nixpkgs.nixlore.dev>
In-Reply-To: <74499@nixpkgs.nixlore.dev>
References: <74499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74499#issuecomment-559554967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the [T2 version](https://git.archlinux.org/svntogit/packages.git/commit/trunk/xvfb-run?h=packages/xorg-server&id=9cb733cefa92af3fca608fb051d5251160c9bbff) seems to have introduced an `--auto-display` flag.

It would be nice if we managaed to upstream the script into xorg itself.
