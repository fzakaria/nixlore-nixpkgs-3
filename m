From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable support for brcmfmac driver
Date: Fri, 25 Dec 2015 21:10:57 +0000
Message-ID: <9969.c167262714@nixpkgs.nixlore.dev>
In-Reply-To: <9969@nixpkgs.nixlore.dev>
References: <9969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9969#issuecomment-167262714
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@EgidioCaprino The live CD probably has all of the firmware binaries installed, but the default install might not include them. Could you check that you have the [linux-firmware package](https://www.archlinux.org/packages/core/any/linux-firmware/) installed? Aside from that, I'm not sure how to interpret the log you posted - I don't see any information about _why_ `netctl` is exiting. You might have better luck posting a question on Arch's forums.
