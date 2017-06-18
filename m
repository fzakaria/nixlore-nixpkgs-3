From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram-reloader.service broken by security.lockKernelModules
Date: Sun, 18 Jun 2017 08:14:12 +0000
Message-ID: <26686.c309263524@nixpkgs.nixlore.dev>
In-Reply-To: <26686@nixpkgs.nixlore.dev>
References: <26686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26686#issuecomment-309263524
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly specifying the kernel modules required by zram is an option (in `boot.kernelModules`).
