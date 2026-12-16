From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moletun: init at 2.3.1
Date: Wed, 16 Dec 2026 15:43:14 +0000
Message-ID: <603180.r6374586518@nixpkgs.nixlore.dev>
In-Reply-To: <603180@nixpkgs.nixlore.dev>
References: <603180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603180#pullrequestreview-6374586518
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216154314.WU6xdaSegq-PK3L90ialVWRVCw9iZnZ1YSu3E68TUsU@z>

Changes requested.

Thanks for your contribution.

https://moletun.com/en/guides/linux-gaming-setup We'd probably want a module to set the `cap_net_admin` and firewall options as well.

It looks like there's a separate server binary that should also be packaged.
