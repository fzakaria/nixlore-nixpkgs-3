From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_kicad_=E2=80=94_build_error?=
Date: Thu, 01 Mar 2018 08:16:45 +0000
Message-ID: <35836.c369511093@nixpkgs.nixlore.dev>
In-Reply-To: <35836@nixpkgs.nixlore.dev>
References: <35836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35836#issuecomment-369511093
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now 17.09.3099.ebe462bdc94
while (true) ; do cat /proc/meminfo | grep MemAvailable | sed "s/MemAvailable:    //"; sleep 0.1; done > freeMem.txt
and then sort it ;-)
Maybe awk would be more appropriate but "this" immediately came in mind ;-)

Minimum free (during nix-rebuild) memory was 3 934 984 kB.
All is ok...
Will try to repeat it with 3G memory free (there was more during that build) and watch...

Maybe it worth to close ticket...
And open it later...
