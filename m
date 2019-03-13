From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nsis: init at 3.04
Date: Wed, 13 Mar 2019 17:25:04 +0000
Message-ID: <56990.c472523895@nixpkgs.nixlore.dev>
In-Reply-To: <56990@nixpkgs.nixlore.dev>
References: <56990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56990#issuecomment-472523895
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit strange that we are repackaging a ubuntu package. Looking at AUR [1] this doesn't seem to be such a complicated package. It does require a cross-compiled zlib though, which nixpkgs should be able to provide.

[1] https://aur.archlinux.org/packages/nsis/
