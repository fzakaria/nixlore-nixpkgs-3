From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Sun, 26 May 2019 09:51:36 +0000
Message-ID: <61851.c495984921@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-495984921
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I debug the battery problem separately or just assume I'll figure it out after figuring out the lockup problem?

Could be connected then, but it's up to you. But why not, since it's probably easier to debug. You could also check the kernel log if there is something odd in there. And I would also use the latest stable kernel (`boot.kernelPackages = pkgs.linuxPackages_latest;`) in case the problem is already fixed there (if you don't use that already).
