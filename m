From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: rtw89 firmware broken under 7.3.8 kernel using rtw89_8852ce
Date: Tue, 22 Dec 2026 22:49:38 +0000
Message-ID: <599519.c7970724698@nixpkgs.nixlore.dev>
In-Reply-To: <599519@nixpkgs.nixlore.dev>
References: <599519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599519#issuecomment-7970724698
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is apparently fixed in v0.27.138.3 [here](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?h=main&id=ac919d500772302aab88f1ff3d76460a771afc8f).  Presumably that fix will land in the next linux-firmware included in nixpkgs, as the current version in master of the whole bundle is 20261124.
