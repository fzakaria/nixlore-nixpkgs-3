From: "wirthan" <wirthan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mount xfs root partition with kernel 4.19 or later
Date: Mon, 15 Apr 2019 16:26:49 +0000
Message-ID: <59384.c483323239@nixpkgs.nixlore.dev>
In-Reply-To: <59384@nixpkgs.nixlore.dev>
References: <59384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59384#issuecomment-483323239
X-GitHub-Login: wirthan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa, I think you misunderstood. The issue is perfectly reproducible: As soon as I switch to 19.03 my system will not boot anymore. Because I simply cannot try to mount a partition on a system that is not bootable, I tested the correctness of the device files by using 18.09. And that works perfectly.

But actually I made some progress: By switching back to kernel 4.14, my system can boot.
Maybe I should change the title to "Cannot mount xfs root partition with kernel 4.19".
