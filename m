From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: kconfig-5.54.0: 1 advisory
Date: Wed, 02 Oct 2019 10:00:44 +0000
Message-ID: <70102.c537424679@nixpkgs.nixlore.dev>
In-Reply-To: <70102@nixpkgs.nixlore.dev>
References: <70102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70102#issuecomment-537424679
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs https://cgit.kde.org/kconfig.git/patch/?id=5d3e71b1d2ecd2cb2f910036e614ffdfc895aa22 backported to kconfig in release-19.03. 19.09 and master are on KDE 5.61.0 which is not impacted.
