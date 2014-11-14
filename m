From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to boot with kernel setting INTEL_IOMMU_DEFAULT_ON
Date: Fri, 14 Nov 2014 18:18:17 +0000
Message-ID: <4956.c63106367@nixpkgs.nixlore.dev>
In-Reply-To: <4956@nixpkgs.nixlore.dev>
References: <4956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4956#issuecomment-63106367
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, it's not that big problem for me because I know how to solve this issue. But in short term, additional users may stumble across this kernel option too.

How common is the use-case for DMA Remapping Devices ? Kernel default config supports iommu it just has to be enabled. IMO it is safer to do not enable it as a default. Everybody is free to set intel_iommu=on if there is a desire.

I will wait a few days, maybe someone else can make a statement how to proceed further
