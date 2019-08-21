From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does runInLinuxVM really need "kvm" in systemFeatures?
Date: Wed, 21 Aug 2019 07:51:51 +0000
Message-ID: <67079.c523341224@nixpkgs.nixlore.dev>
In-Reply-To: <67079@nixpkgs.nixlore.dev>
References: <67079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67079#issuecomment-523341224
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm questioning if kvm in requiredSystemFeatures is needed for kvm support.

I don't think Nix has support for picking KVM-capable builders if they exist and ignoring the requirement otherwise.
