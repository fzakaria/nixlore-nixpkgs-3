From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for *.dmg archives on OS X
Date: Tue, 01 Mar 2016 22:02:22 +0000
Message-ID: <12969.c190925461@nixpkgs.nixlore.dev>
In-Reply-To: <12969@nixpkgs.nixlore.dev>
References: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969#issuecomment-190925461
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might also consider `libarchive` and its `bsdtar` util (very good one btw) which can detect and handle many types of archives.
