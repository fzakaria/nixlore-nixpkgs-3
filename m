From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeoffice: unable to unlock
Date: Wed, 16 Oct 2019 14:49:23 +0000
Message-ID: <71228.c542739164@nixpkgs.nixlore.dev>
In-Reply-To: <71228@nixpkgs.nixlore.dev>
References: <71228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71228#issuecomment-542739164
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another data point: registration works for me in in a `buildFHSUserEnv` with FreeOffice, so it seems that it cannot find some utility or library. While `strace`-ing it seems to execute `ls` at some point as `/bin/ls`.
