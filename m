From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 25 Sep 2020 09:54:55 +0000
Message-ID: <79370.c698838991@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-698838991
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorki Mainline `linuxPackages_4_19`. I just tried with `linuxPackages_latest` which passes the build, but it does not boot: uboot reports `ERROR: Did not find a cmdline Flattened Device Tree` after which a `Staring kernel...` but stops there. I do not know if this is caused by the 5.8 kernel or the DT overlay.

EDIT: just tried a build without the overlay and got the same error. Is support for older kernel versions possible?
