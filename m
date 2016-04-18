From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages: remove kernelHeaders
Date: Mon, 18 Apr 2016 13:38:49 +0000
Message-ID: <14784.c211381979@nixpkgs.nixlore.dev>
In-Reply-To: <14784@nixpkgs.nixlore.dev>
References: <14784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14784#issuecomment-211381979
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linus on API headers: http://lkml.iu.edu/hypermail/linux/kernel/0007.3/0587.html The way I read this, you always want the API headers that were used for libc, which I think strengthens the argument for removing `linuxPackages.kernelHeaders`.
