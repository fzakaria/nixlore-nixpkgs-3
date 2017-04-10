From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixops deployment when using `boot.initrd.network.ssh`
Date: Mon, 10 Apr 2017 07:27:20 +0000
Message-ID: <24727.c292870361@nixpkgs.nixlore.dev>
In-Reply-To: <24727@nixpkgs.nixlore.dev>
References: <24727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24727#issuecomment-292870361
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the only working solution I found was to revert b09490a3229dd5ac4169248ee38ca22e357c0aa2.
