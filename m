From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilty Roundup 32
Date: Mon, 15 Jan 2018 08:24:27 +0000
Message-ID: <33826.c357612366@nixpkgs.nixlore.dev>
In-Reply-To: <33826@nixpkgs.nixlore.dev>
References: <33826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33826#issuecomment-357612366
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libarchive` issues go in the opposite order as issues and as CVEs…

`CVE-2017-14503` is https://github.com/libarchive/libarchive/issues/948 and `CVE-2017-14501` is https://github.com/libarchive/libarchive/issues/949

Both are found with AFL, both originally reported to Debian, apparently neither Debian nor the upstream has any patches or specific ideas about causes.
