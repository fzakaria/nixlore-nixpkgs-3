From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 23:03:31 +0000
Message-ID: <608718.c8202777997@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#issuecomment-8202777997
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229230331._95u6jXWFgVJSGp5HrA8pNJquOx27ds7W2Pnohfw3eA@z>

If it can't track upstream, probably better to remove it. Debian was on the ball this time but if FreeBSD won't maintain it there is no point for us to. That being said, any way for us to do an update script for the gssapi patched OpenSSH?
