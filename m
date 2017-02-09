From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 21
Date: Thu, 09 Feb 2017 06:59:59 +0000
Message-ID: <22549.c278562898@nixpkgs.nixlore.dev>
In-Reply-To: <22549@nixpkgs.nixlore.dev>
References: <22549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22549#issuecomment-278562898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webkitgtk24x`: we still have https://github.com/NixOS/nixpkgs/issues/18312 open for outdated webkit. For the `liferea` case: upstream now has a new -rc2 version that does build against newer libwebkit, but it didn't work well for me.
