From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libarchive (cpio) directory traversal vulnerability
Date: Sun, 15 Mar 2015 21:29:53 +0000
Message-ID: <6799.c81249744@nixpkgs.nixlore.dev>
In-Reply-To: <6799@nixpkgs.nixlore.dev>
References: <6799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6799#issuecomment-81249744
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like libarchive has its own `cpio/cpio.c`, so I don't think the patch for the separate cpio expression fixes this.
