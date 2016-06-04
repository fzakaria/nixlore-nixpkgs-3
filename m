From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Sat, 04 Jun 2016 09:32:31 +0000
Message-ID: <15970.c223746400@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-223746400
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot!
I had add the string and run `nixos-rebuild switch`.
So, it's runs but throw error messages, for example:
`firejail chromium`
Reading profile /nix/store/w2nwl1w05pnjc1k3p3kxw2558kxyv71m-firejail-0.9.38/etc/firejail/chromium.profile
Reading profile /nix/store/w2nwl1w05pnjc1k3p3kxw2558kxyv71m-firejail-0.9.38/etc/firejail/disable-mgmt.inc
Reading profile /nix/store/w2nwl1w05pnjc1k3p3kxw2558kxyv71m-firejail-0.9.38/etc/firejail/disable-secret.inc
Reading profile /nix/store/w2nwl1w05pnjc1k3p3kxw2558kxyv71m-firejail-0.9.38/etc/firejail/disable-common.inc
Reading profile /nix/store/w2nwl1w05pnjc1k3p3kxw2558kxyv71m-firejail-0.9.38/etc/firejail/whitelist-common.inc
Parent pid 559, child pid 560
Error: invalid /etc/pulse/client.conf file
Error: cannot establish communication with the parent, exiting...
