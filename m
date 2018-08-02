From: "galaxite" <galaxite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver Failure on GeForce GTX 1050 Ti
Date: Thu, 02 Aug 2018 00:03:21 +0000
Message-ID: <44284.c409763315@nixpkgs.nixlore.dev>
In-Reply-To: <44284@nixpkgs.nixlore.dev>
References: <44284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44284#issuecomment-409763315
X-GitHub-Login: galaxite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu Do you know what kernels ambrop's solution works on? After implementing the `boot.kernelPackages = pkgs.linuxPackages_latest` fix above I'm currently using 4.17.11. (As a side note, how are you using 4.18.0-rc7?)
