From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeating bootup and shutdown errors in journald
Date: Wed, 16 Jul 2014 07:27:27 +0000
Message-ID: <3280.c49132220@nixpkgs.nixlore.dev>
In-Reply-To: <3280@nixpkgs.nixlore.dev>
References: <3280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3280#issuecomment-49132220
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast TSC was apprarently meant to be raised as info, not error. But the patch hasn't been accepted into kernel I think: http://lkml.iu.edu//hypermail/linux/kernel/1209.3/00224.html
