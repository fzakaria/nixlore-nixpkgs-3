From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 03 Dec 2019 21:40:48 +0000
Message-ID: <68809.c561369328@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-561369328
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did these changes make it into `nixos-19.09`? I ask, because I just got a RX 5700 XT and it works with `videoDrivers = [ "vesa" ];` (it reports it is using kernel module `amdgpu`), but the performance is lacking. I don't have configured anything special for it, so maybe I am missing some configuration?

Edit: I cannot see the llvm bump from 7 to 9 in 19.09, so I am trying to update to nixos-unstable now, hopefully that improves matters.
