From: "wirthan" <wirthan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mount xfs root partition with kernel 4.19 or later
Date: Sun, 14 Apr 2019 09:29:07 +0000
Message-ID: <59384.c482937754@nixpkgs.nixlore.dev>
In-Reply-To: <59384@nixpkgs.nixlore.dev>
References: <59384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59384#issuecomment-482937754
X-GitHub-Login: wirthan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Actually, I mount the partitions by-label, but changed temporary to UUID in order to figure out which one of the generated fstab files is used. The issue originally appeared with the by-label setup.
