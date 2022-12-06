From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard works in BIOS but not anywhere else
Date: Tue, 06 Dec 2022 13:54:42 +0000
Message-ID: <65630.c1339425869@nixpkgs.nixlore.dev>
In-Reply-To: <65630@nixpkgs.nixlore.dev>
References: <65630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65630#issuecomment-1339425869
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issue on iLo4 on a HP Proliant Microserver Gen8. By setting `intremap=nosid` and `intel_iommu=off` I was able to use the keyboard again as outlined here: https://serverfault.com/questions/1077297/ilo4-and-almalinux-centos8-do-not-work-properly
