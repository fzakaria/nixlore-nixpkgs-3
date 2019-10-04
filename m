From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos module zfs: provide /etc/zfs/zpool.d
Date: Fri, 04 Oct 2019 11:42:54 +0000
Message-ID: <70240.c538363082@nixpkgs.nixlore.dev>
In-Reply-To: <70240@nixpkgs.nixlore.dev>
References: <70240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70240#issuecomment-538363082
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it works, but it adds dependency to sudo, smartmontools, and sysstat.
