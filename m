From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ARM changes for the Jetson TK1 (and other multiplatform boards)
Date: Thu, 07 May 2015 10:42:39 +0000
Message-ID: <7740.c99810282@nixpkgs.nixlore.dev>
In-Reply-To: <7740@nixpkgs.nixlore.dev>
References: <7740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7740#issuecomment-99810282
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jookia I believe the distro scripts look for both `extlinux/extlinux.conf` and `boot.scr.uimg`, where the latter is a script wrapped with `mkuimage`. Also, I think an extlinux menu entry can have  `LOCALBOOT`  tag which runs some predefined command from the U-Boot environment.
