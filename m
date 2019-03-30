From: "bene1618" <bene1618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Sat, 30 Mar 2019 06:27:14 +0000
Message-ID: <58526.c478212858@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#issuecomment-478212858
X-GitHub-Login: bene1618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really an expert, but ArchLinux starts dhcpcd with the -b flag by default: Here is the ArchLinux [dhcpcd.service](https://git.archlinux.org/svntogit/packages.git/tree/trunk/dhcpcd.service?h=packages/dhcpcd) file. Additionally, I kept the standard behaviour - I only added the option of forking to the background, which actually might be helpful in many cases.
