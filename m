From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 6.4.1 -> 6.5.1
Date: Fri, 31 Jan 2020 04:56:11 +0000
Message-ID: <78420.c580581757@nixpkgs.nixlore.dev>
In-Reply-To: <78420@nixpkgs.nixlore.dev>
References: <78420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78420#issuecomment-580581757
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evanjs If you want to drop `dpkg` dependency it might also make sense to fetch the `*.tar.gz` file instead of the `*.deb` one.
