From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel 5.4.29 broke wireguard
Date: Sat, 04 Apr 2020 02:08:58 +0000
Message-ID: <84009.c608955897@nixpkgs.nixlore.dev>
In-Reply-To: <84009@nixpkgs.nixlore.dev>
References: <84009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84009#issuecomment-608955897
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this wasn't backported to 19.09, but that's also broken, if you're using a 5.4 (e.g. `linuxPackages_latest`) kernel.
