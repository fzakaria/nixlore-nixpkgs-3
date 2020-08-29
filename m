From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Sat, 29 Aug 2020 15:28:21 +0000
Message-ID: <65029.c683305297@nixpkgs.nixlore.dev>
In-Reply-To: <65029@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#issuecomment-683305297
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the statement about 1.x contradicts what I'm seeing.

>  This is targeted towards embedded use, as in projects which already embed the bzip2-1.0.6 sources and undoubtedly patch the build system.

Does the newer fork have large changes in general or just the build system, something like cmake or meson is much more likely to work in a maintainable way.
