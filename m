From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Sun, 30 Apr 2017 11:57:48 +0000
Message-ID: <1858.c298228000@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-298228000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixos-install` tools does (now) generate the mounts as `/dev/disk/by-uuid`.  (I believe it wasn't the case years ago.)  If people explicitly write `/dev/sXXn`, I'd expect they know what they're doing, but I don't see good arguments *against* adding something similar to what you suggest.
