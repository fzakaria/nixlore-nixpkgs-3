From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/make-ext4: bump fudge factor to 96 MiB
Date: Fri, 31 May 2019 01:21:14 +0000
Message-ID: <62262.c497540959@nixpkgs.nixlore.dev>
In-Reply-To: <62262@nixpkgs.nixlore.dev>
References: <62262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62262#issuecomment-497540959
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, I found another block count that requires a bump to 128 MiB.

I agree this solution is not workable. I'll keep this open while I try to pin down the bug in `resize2fs`.
