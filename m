From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sw-raid: make mdmon start from initrd
Date: Thu, 25 Feb 2016 19:03:24 +0000
Message-ID: <13447.c188932429@nixpkgs.nixlore.dev>
In-Reply-To: <13447@nixpkgs.nixlore.dev>
References: <13447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13447#issuecomment-188932429
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [the description of `mdmon`](http://www.dsm.fordham.edu/cgi-bin/man-cgi.pl?topic=mdmon&ampsect=8) it seems that this is needed for special metadata formats, such as Intel proprietary format (so-called "Intel fake RAID") -- they are implemented in userspace.
