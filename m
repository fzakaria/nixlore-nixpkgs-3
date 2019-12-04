From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Wed, 04 Dec 2019 00:06:14 +0000
Message-ID: <68809.c561413941@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-561413941
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Enzime Yeah, I indeed noticed the missing LLVM bump to 9, too bad it is not backported, but considering the driver support still seems somewhat unstable, it makes sense for it to still only be available in `nixos-unstable`. So far I have yet to notice any hangup or issue, but I guess it could not hurt to use the latest graphics drivers in the case of such a recent GPU, so thanks for the kernel suggestion!
