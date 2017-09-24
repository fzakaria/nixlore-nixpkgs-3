From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Sun, 24 Sep 2017 20:54:29 +0000
Message-ID: <29019.c331739553@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-331739553
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine, I can `ls /boot` again and `nixos-rebuild` also works after enabling `security.lockKernelModules`
