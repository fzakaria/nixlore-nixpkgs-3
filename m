From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Mon, 18 Apr 2016 09:29:08 +0000
Message-ID: <14789.c211293970@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-211293970
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it can't find the kernel where it expected it, so your boot config is wrong somehow. Try finding where it should get the kernel from by going into the grub command line and using tab completion on the disks.
