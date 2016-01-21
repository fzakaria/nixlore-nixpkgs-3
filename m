From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Thu, 21 Jan 2016 18:20:37 +0000
Message-ID: <11817.c173662970@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-173662970
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a1russell I propose this issue be closed once the patch has been merged and everyone is happy.
My proposed merge will be fine to apply both to master and stable.

I will be making derivation enhancements separately (a re-write) as I intend to fork out ati-drivers into amd-drivers or amd-unfree or some such due to the drop of support for Radeon HD 5 & 6 K in the latest driver from AMD.
What really is missing from that plan is a way to option select the xserver version. It looks like this ati driver is the only thing holding back xserver 1.18 in nixos. I do not think that is fair on others who want the improvements and fixes which 1.18 brings. I just need to work out a way around it.
