From: "tyhicks" <tyhicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: cannot see any files when mounting after upgrade
Date: Thu, 28 Jul 2016 16:16:03 +0000
Message-ID: <16766.c235945439@nixpkgs.nixlore.dev>
In-Reply-To: <16766@nixpkgs.nixlore.dev>
References: <16766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16766#issuecomment-235945439
X-GitHub-Login: tyhicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two commits that Jann mentioned above are now in Linus' tree and have "Cc: stable@vger.kernel.org" in bottom of the commit message. This is in line with "Option 1" of getting patches into the linux-stable kernel trees, as documented here:

  https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/tree/Documentation/stable_kernel_rules.txt

I don't plan on taking any other action at this time as the patches should be showing up in the linux-stable tree automatically. If we don't see them incorporated soon, we should prod the maintainers on the stable kernel list.
