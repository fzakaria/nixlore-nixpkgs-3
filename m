From: "justgerd" <justgerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Applespi: Package and Nixos flag
Date: Sun, 28 Jul 2019 23:12:56 +0000
Message-ID: <51539.c515803200@nixpkgs.nixlore.dev>
In-Reply-To: <51539@nixpkgs.nixlore.dev>
References: <51539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51539#issuecomment-515803200
X-GitHub-Login: justgerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently as of the upcoming v5.3 kernel release, the driver has been upstreamed and merged into the kernel? making this PR partially unnecessary as long as it is built into the kernel as a module.
https://github.com/torvalds/linux/commit/038b1a05eae6666b731920e46f47d8e2332e07ff#diff-21f587dcb9b25ed3dcff9dade6b0aa67

I do no longer actively use nixos (or any linux for that matter) on my macbook anymore, but I would be willing to test the upstreamed driver and re-visit this PR.

(also, on another note, the original cb22 driver seems to be unmaintained, but roadrunner2's fork seems to be actively worked on)

oh yeah; I almost forgot, only on macbook8,1 (that is the 2015 12-inch macbook), resume from standby still doesn't work as the driver locks up (last time I tried it out was about a month ago; could theoretically be fixed)
