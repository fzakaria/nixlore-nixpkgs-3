From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos manual: Adds some examples of how to use fdisk.
Date: Sun, 17 Dec 2017 01:09:53 +0000
Message-ID: <31068.c352223954@nixpkgs.nixlore.dev>
In-Reply-To: <31068@nixpkgs.nixlore.dev>
References: <31068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31068#issuecomment-352223954
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have any more thoughts on this?

I know the partition order is a bit out of the ordinary, but it seems to work and I think it leads to a good "flow" through the document, particularly with regard to the other parts of the installation instructions that refer to the various partitions.  

If this had the normal partition order, I think the flow on effects would mean that we couldn't merge the BIOS and UEFI sections, and that adding different `fdisk` instructions to the two different sets of instructions would increase the chance of confusing new users even more.
