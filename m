From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Inappropriate ioctl for device while reading flags on /var/empty" when /var/empty is on tmpfs
Date: Tue, 20 Sep 2016 18:14:18 +0000
Message-ID: <18781.c248385599@nixpkgs.nixlore.dev>
In-Reply-To: <18781@nixpkgs.nixlore.dev>
References: <18781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18781#issuecomment-248385599
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that depends on the Nix store being immutable, which is not necessarily the case. Also files in the Nix store can be owned by the `nixbld` group.
