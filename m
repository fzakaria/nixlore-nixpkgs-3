From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xenPackages: deprecate Xen 4.5, security support ended
Date: Thu, 15 Mar 2018 11:01:51 +0000
Message-ID: <36770.c373338557@nixpkgs.nixlore.dev>
In-Reply-To: <36770@nixpkgs.nixlore.dev>
References: <36770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36770#issuecomment-373338557
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving to `slim` (guess that's what you mean) sounds good - we'll get upstream qemu fixes earlier. One caveat is that the Xen project claims to add some extra fixes: 

>  The qemu-xen code is maintained upstream in the qemu.org git trees. In addition the Xen project also maintains its own stable branch of qemu, based on the upstream stable branches with a small number of additional fixes for Xen. 
 
Don't know about the number or importance of such additional fixes.
