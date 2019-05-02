From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixops deployment when using `boot.initrd.network.ssh`
Date: Thu, 02 May 2019 06:32:18 +0000
Message-ID: <24727.c488565951@nixpkgs.nixlore.dev>
In-Reply-To: <24727@nixpkgs.nixlore.dev>
References: <24727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24727#issuecomment-488565951
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I’ve just hit this issue during a NixOS 19.03 install from the installation media (not using NixOps). The script building the `initrd` keeped saying the file did not exist, where I would `cat` it by just copy-pasting the “missing” path. Not sure it has the exact same cause, but the error message is the very same.
