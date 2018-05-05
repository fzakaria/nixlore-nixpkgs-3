From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminus not found by fontconfig in 18.03
Date: Sat, 05 May 2018 08:18:27 +0000
Message-ID: <38017.c386789147@nixpkgs.nixlore.dev>
In-Reply-To: <38017@nixpkgs.nixlore.dev>
References: <38017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38017#issuecomment-386789147
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium uses its own bundled fontconfig, built during the huge build, just as it does with many other libraries &ndash; see `CC obj/third_party/fontconfig/fontconfig/...` in [the logs](https://nix-cache.s3.amazonaws.com/log/bs9qm0qlbggpjwzvza7xr17iglhwhq9s-chromium-66.0.3359.139.drv).  I have no idea what differences they have.
