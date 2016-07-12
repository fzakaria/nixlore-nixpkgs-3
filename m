From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: init at 20160708
Date: Tue, 12 Jul 2016 08:11:18 +0000
Message-ID: <16856.c231968818@nixpkgs.nixlore.dev>
In-Reply-To: <16856@nixpkgs.nixlore.dev>
References: <16856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16856#issuecomment-231968818
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think splitting the kernel module and the command line tool into different store paths would make sense. That's also how @wkennington packaged it (https://github.com/triton/triton/blob/master/pkgs/all-pkgs/wireguard/default.nix & https://github.com/triton/triton/blob/master/pkgs/top-level/all-packages.nix#L2258-L2260) and how he's using it in hin config.
