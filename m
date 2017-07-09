From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Sun, 09 Jul 2017 14:57:02 +0000
Message-ID: <27093.c313924878@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313924878
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually loading iptables kernel module will mess up nftables. I have blacklisted iptables on my system for that reason. I am not sure about other modules on which both firewall subsystems might depend.
You should check the difference of loaded kernel modules in this case.
