From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Thu, 26 Apr 2018 02:50:38 +0000
Message-ID: <39386.c384496400@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-384496400
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that’s neat. Either way, bootdir seems to be [set](https://github.com/NixOS/nixpkgs/blob/ca52152a9198ae42e894829f8f192d39ac173356/pkgs/os-specific/linux/firmware/fwupd/default.nix#L58) the same way as in https://github.com/Moredread/nixpkgs/commit/67250f386d73e4a71b30271a6e1b09f7566442d1.
