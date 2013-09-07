From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upower local libusb revert
Date: Sat, 07 Sep 2013 20:42:01 +0000
Message-ID: <942.c24009277@nixpkgs.nixlore.dev>
In-Reply-To: <942@nixpkgs.nixlore.dev>
References: <942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/942#issuecomment-24009277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit confused. The bugzilla patch isn't upstreamed yet. It does apply against git trees, as they run autoreconf before every release (as is usual). However, during compilation I run into some problem... probably let's apply this fix until upstream settles a bit :-)
