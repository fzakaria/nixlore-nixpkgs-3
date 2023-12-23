From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit popup appears after adjusting brightness in xfce
Date: Sat, 23 Dec 2023 19:14:39 +0000
Message-ID: <77485.c1868354243@nixpkgs.nixlore.dev>
In-Reply-To: <77485@nixpkgs.nixlore.dev>
References: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485#issuecomment-1868354243
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed and when switching from a NixOS version without this fix to a version with it without rebuilding is the last time you will see this. So probably no need to document it. Also you should generally reboot NixOS after major updates of graphical environment anyway.
