From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph error
Date: Fri, 13 Mar 2015 14:53:22 +0000
Message-ID: <6773.c79011205@nixpkgs.nixlore.dev>
In-Reply-To: <6773@nixpkgs.nixlore.dev>
References: <6773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6773#issuecomment-79011205
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `boot.kernelModules = [ "ceph" ]` but still nothing :(
Don't I have to add something to `boot.initrd.avaliableKernelModules` or `boot.extraModulePackages`?
