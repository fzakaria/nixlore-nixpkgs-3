From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible x-updates regression
Date: Mon, 04 Aug 2014 09:14:11 +0000
Message-ID: <3453.c51033780@nixpkgs.nixlore.dev>
In-Reply-To: <3453@nixpkgs.nixlore.dev>
References: <3453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3453#issuecomment-51033780
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear the problem is that now sysconfdir of fontconfig is $out/etc instead of /etc. Note we have an /etc/fonts with nixos files.
