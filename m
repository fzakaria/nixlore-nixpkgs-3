From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remounting ZFS read-only returns exit status 128
Date: Tue, 19 Apr 2016 08:52:36 +0000
Message-ID: <14783.c211807249@nixpkgs.nixlore.dev>
In-Reply-To: <14783@nixpkgs.nixlore.dev>
References: <14783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14783#issuecomment-211807249
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange - I think this is a zfs issue though. Can you dig through https://github.com/zfsonlinux/zfs/search?q=remount&type=Issues&utf8=%E2%9C%93 to see if anything matches?
