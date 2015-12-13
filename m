From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: long boot time on NixOS 15.09
Date: Sun, 13 Dec 2015 20:16:43 +0000
Message-ID: <11650.c164294586@nixpkgs.nixlore.dev>
In-Reply-To: <11650@nixpkgs.nixlore.dev>
References: <11650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11650#issuecomment-164294586
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, most likely it's a XFS-specific regression in GRUB then. It hasn't always been like this, although for quite a long time (even before 15.09 release IIRC).
