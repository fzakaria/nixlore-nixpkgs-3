From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error work systemd-sysctl service with kernel 5.5 and hardened profile
Date: Wed, 17 Nov 2021 16:15:24 +0000
Message-ID: <79294.c971733942@nixpkgs.nixlore.dev>
In-Reply-To: <79294@nixpkgs.nixlore.dev>
References: <79294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79294#issuecomment-971733942
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe something to do with `security.lockKernelModules = mkDefault true;`
