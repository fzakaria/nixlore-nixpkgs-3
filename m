From: "smalltalker55" <smalltalker55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops broken in master
Date: Fri, 30 Nov 2018 09:52:46 +0000
Message-ID: <50419.c443150909@nixpkgs.nixlore.dev>
In-Reply-To: <50419@nixpkgs.nixlore.dev>
References: <50419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50419#issuecomment-443150909
X-GitHub-Login: smalltalker55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tested nixops-1.6.1pre2706_d5ad09c on my Mac, it hung when I tried to deploy/destroy a small deployment to VisualBox.   I decided to delete the vm from VisualBox and try again.   Then it gave me an error from VBoxManage: could not find a virtual machine.   Duh!   I thought it would just create it.   That is what the old version of nixops would do.
