From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Fri, 02 Sep 2016 14:36:03 +0000
Message-ID: <18209.c244392635@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-244392635
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for `nixpkgs.linuxPackages_4_7.spl.*` fixes are in [their master](https://github.com/zfsonlinux/spl/commit/fdbc1ba99d1f4d3958189079eee9b6c957e0264b) but no idea if they plan any release soon.

should we include a latest master for kernels >= 4.7?
