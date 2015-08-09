From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting LD_LIBRARY_PATH breaks meld, ansible, possibly any Python app in Nixpkgs that use lib-dynload
Date: Sun, 09 Aug 2015 20:20:52 +0000
Message-ID: <9186.c129234389@nixpkgs.nixlore.dev>
In-Reply-To: <9186@nixpkgs.nixlore.dev>
References: <9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9186#issuecomment-129234389
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why shouldn't programs break when you set such an `LD_LIBRARY_PATH`? I believe you can "break" any program on any regular distro by these variables (`LD_PRELOAD` is probably even better for that purpose).
