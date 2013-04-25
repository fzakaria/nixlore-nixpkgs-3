From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Thu, 25 Apr 2013 20:20:56 +0000
Message-ID: <441.c17037853@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17037853
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see that the crashes are probably independent of this issue (I'm testing too many things at once :-).

https://bugzilla.xfce.org/show_bug.cgi?id=9709 Here it's connected to glib>2.35, but the real root seems to be much deeper (glibc) https://bugs.archlinux.org/task/34630#comment108896 .
