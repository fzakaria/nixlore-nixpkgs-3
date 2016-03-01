From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enabling Media PCI adapters (needed for PCI DVB cards)
Date: Tue, 01 Mar 2016 20:31:01 +0000
Message-ID: <13600.c190888817@nixpkgs.nixlore.dev>
In-Reply-To: <13600@nixpkgs.nixlore.dev>
References: <13600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13600#issuecomment-190888817
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit enables Linux kernel media drivers for both PCI and PCIe bus. Maybe it should be optional because it adds time to compile and it is not common to have one of these cards. They tend to be installed by enthusiasts.
I approve of the idea. I just think it should be an option switch.
