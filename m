From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Group `netdev` is missing when using Avahi
Date: Fri, 04 May 2018 11:11:25 +0000
Message-ID: <5404.c386569974@nixpkgs.nixlore.dev>
In-Reply-To: <5404@nixpkgs.nixlore.dev>
References: <5404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5404#issuecomment-386569974
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you talking about this kind of stuff: `TAG+="uaccess", TAG+="udev-acl”`? 

There are still ones using plugdev here: https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/hardware
