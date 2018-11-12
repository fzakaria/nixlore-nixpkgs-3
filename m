From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03pre120540.b8f7027360 breaks Xorg under VirtualBox
Date: Mon, 12 Nov 2018 08:31:25 +0000
Message-ID: <31889.c437796750@nixpkgs.nixlore.dev>
In-Reply-To: <31889@nixpkgs.nixlore.dev>
References: <31889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31889#issuecomment-437796750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that the driver would just work if we [compiled it ourselves ](https://lists.x.org/archives/xorg-announce/2017-November/002827.html).  Another option might be to default to `"modesetting"`.  Still, I know really nothing about virtualbox, so it's hard for me to move it forward.
