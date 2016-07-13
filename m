From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Keep trying root import until it works
Date: Wed, 13 Jul 2016 00:38:35 +0000
Message-ID: <16901.c232223045@nixpkgs.nixlore.dev>
In-Reply-To: <16901@nixpkgs.nixlore.dev>
References: <16901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16901#issuecomment-232223045
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously, since the original problem is that NVMe devices appear asynchronously and 'udevadm settle' _does nothing_, this patch only helps if you happen to be running ZFS on the device. I'm not being very comprehensive here; it scratches my own itch, and nothing else, because I don't have time to test any other configurations.
