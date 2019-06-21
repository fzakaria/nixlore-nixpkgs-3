From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Fri, 21 Jun 2019 11:49:23 +0000
Message-ID: <2079.c504397712@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-504397712
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's not too hard to realize something like this using kexec. I am using @cleverca22's kexec files to automatically install NixOS to Hetzner Cloud VMs, though it is not integrated with NixOps. 
Basically I just took the kexec script and added a service that runs the necessary commands to install NixOS, and reboots.
