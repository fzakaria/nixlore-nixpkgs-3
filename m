From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium + enablePepperFlash is now giving me chromium-binary-plugins-flashVersion.2.999.999
Date: Sun, 31 Jan 2016 09:10:59 +0000
Message-ID: <12710.c177446715@nixpkgs.nixlore.dev>
In-Reply-To: <12710@nixpkgs.nixlore.dev>
References: <12710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12710#issuecomment-177446715
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the output in the chromium-binary-plugin-flash directory in the store... Previously it was just a string `20.0.0.228`. Now it was a path to a file that didn't exist: `/nix/store/5bz75h4hk1nxbzak1rf7s207gipd6cgq-chromium-binary-plugins-flashVersion`

Actually, it looks like `$flashVersion` is empty and is getting populated with `${flash}Version`.
