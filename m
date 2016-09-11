From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pin packages to python2
Date: Sun, 11 Sep 2016 23:36:57 +0000
Message-ID: <18203.c246212458@nixpkgs.nixlore.dev>
In-Reply-To: <18203@nixpkgs.nixlore.dev>
References: <18203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18203#issuecomment-246212458
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, though I don't use `nmap`, so I'm not sure about disabling python and losing default `ndiff` and `zenmap` binaries, maybe a lot of people may want them as a common case? cc @mornfall @thoughtpolice @fpletz
