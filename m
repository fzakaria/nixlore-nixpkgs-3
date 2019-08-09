From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent interface names in VMs
Date: Fri, 09 Aug 2019 11:29:11 +0000
Message-ID: <34233.c519884625@nixpkgs.nixlore.dev>
In-Reply-To: <34233@nixpkgs.nixlore.dev>
References: <34233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34233#issuecomment-519884625
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is to be expected. `enp0s2` is derived from the network interface metadata and both virtualization technologies emulate different hardare.
