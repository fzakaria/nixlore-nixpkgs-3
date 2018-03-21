From: "rwmjones" <rwmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `guestmount` fails with missing 'suitable libguestfs supermin'
Date: Wed, 21 Mar 2018 11:08:10 +0000
Message-ID: <37540.c374902245@nixpkgs.nixlore.dev>
In-Reply-To: <37540@nixpkgs.nixlore.dev>
References: <37540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37540#issuecomment-374902245
X-GitHub-Login: rwmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

supermin has to be ported to new Linux distros, it doesn't just work out of the box.  See the ph_* modules under https://github.com/libguestfs/supermin/tree/master/src

If you just want it to work for now you can download a fixed appliance from http://download.libguestfs.org/binaries/appliance/ but that isn't a long term solution.
