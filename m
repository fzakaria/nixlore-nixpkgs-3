From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick patch to bump BINPRM_BUF_SIZE from 128 to 1024
Date: Wed, 13 Feb 2019 22:06:26 +0000
Message-ID: <55734.c463394714@nixpkgs.nixlore.dev>
In-Reply-To: <55734@nixpkgs.nixlore.dev>
References: <55734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55734#issuecomment-463394714
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haha so I ran into this gem in a texlive build: https://gist.github.com/dtzWill/5d4324eb3ef9d3c7dfbb0f690768dc91

According to `head -n1|/path/to/file-in-gist|wc -c` it's... **30902** characters, lmao.

That's, uh, a bit intense hahaha  (and quite possibly not a nixpkgs problem and just something silly I'm doing, haven't chased it down yet).
