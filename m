From: "wirthan" <wirthan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mount xfs root partition with kernel 4.19 or later
Date: Sun, 14 Apr 2019 17:13:44 +0000
Message-ID: <59384.c483020137@nixpkgs.nixlore.dev>
In-Reply-To: <59384@nixpkgs.nixlore.dev>
References: <59384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59384#issuecomment-483020137
X-GitHub-Login: wirthan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your answer. I can only try with 18.09. No problems here mounting the root partition by label or UUID.
Because I could not spot the "noatime" option in the kernel xfs docs, I also tried removing it - did not change anything. Havn't tried removing the "defaults" option though. The other ones are mentioned in the docs.
