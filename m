From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_0: restore __kernel_fpu_{begin,restore}
Date: Mon, 02 Dec 2019 00:02:29 +0000
Message-ID: <61076.c560177554@nixpkgs.nixlore.dev>
In-Reply-To: <61076@nixpkgs.nixlore.dev>
References: <61076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61076#issuecomment-560177554
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect yes, I see very 100% `z_wr_iss` CPU usage, see https://github.com/zfsonlinux/zfs/issues/9370.

See also https://github.com/zfsonlinux/zfs/pull/9515.
