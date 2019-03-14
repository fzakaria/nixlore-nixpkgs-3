From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.03 edition
Date: Thu, 14 Mar 2019 09:11:16 +0000
Message-ID: <56826.c472764645@nixpkgs.nixlore.dev>
In-Reply-To: <56826@nixpkgs.nixlore.dev>
References: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826#issuecomment-472764645
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vagrant` only breaks since `libguestfs-appliance` breaks with "Output limit exceeded": https://hydra.nixos.org/build/90481076

I already build my machines from a git branch based on 19.03 (7190a0b696b1813a46bf5d2eaac6104700ff248d) and `vagrant` builds and works fine for me.
