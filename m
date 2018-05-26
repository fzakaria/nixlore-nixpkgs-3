From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra wrapper breaks `xpra start`
Date: Sat, 26 May 2018 18:51:21 +0000
Message-ID: <41106.c392281048@nixpkgs.nixlore.dev>
In-Reply-To: <41106@nixpkgs.nixlore.dev>
References: <41106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41106#issuecomment-392281048
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging by the Xorg log, it actually looks like #30822 may be the root cause here.
