From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM tests broken with 4.14 kernel on host
Date: Wed, 30 Jan 2019 12:31:26 +0000
Message-ID: <54876.c458927182@nixpkgs.nixlore.dev>
In-Reply-To: <54876@nixpkgs.nixlore.dev>
References: <54876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54876#issuecomment-458927182
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same problem on two NixOS 18.09 machines. 

This indeed appears to work again with `boot.kernelPackages = pkgs.linuxPackages_4_19;`, thx!

CPUS:
- i7-8700 Coffee Lake
- i7-5600U Broadwell
