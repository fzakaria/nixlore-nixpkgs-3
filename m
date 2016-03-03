From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 broken
Date: Thu, 03 Mar 2016 21:42:55 +0000
Message-ID: <13658.c191976758@nixpkgs.nixlore.dev>
In-Reply-To: <13658@nixpkgs.nixlore.dev>
References: <13658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13658#issuecomment-191976758
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With kernel 4.0.x and earlier it probably works. I assume updating to 340.96 should solve this. They even claim to support xorg-server-1.18. Would you test with _running_ this patch? e78f5a9 I just tested building against 4.4.x which is the default kernel now.
