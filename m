From: "LiliDeng" <LiliDeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOS on Hyper-v
Date: Tue, 08 Dec 2015 05:02:32 +0000
Message-ID: <9899.c162764043@nixpkgs.nixlore.dev>
In-Reply-To: <9899@nixpkgs.nixlore.dev>
References: <9899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9899#issuecomment-162764043
X-GitHub-Login: LiliDeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it also works for me.

From: Faruk Celik [mailto:notifications@github.com]
Sent: Monday, December 7, 2015 10:29 PM
To: NixOS/nixpkgs nixpkgs@noreply.github.com
Cc: Lili Deng (Wicresoft) v-lide@microsoft.com
Subject: Re: [nixpkgs] Install NixOS on Hyper-v (#9899)

I verified that adding the drivers to your .nix file resolves the issue and wanted to share the line added :
`boot.initrd.kernelModules = ["hv_vmbus" "hv_storvsc"];

—
Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/9899#issuecomment-162539673.
