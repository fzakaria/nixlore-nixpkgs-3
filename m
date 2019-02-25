From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: fix startWhenNeeded and listenAddresses combination for ipv6
Date: Mon, 25 Feb 2019 11:41:29 +0000
Message-ID: <56340.c466980720@nixpkgs.nixlore.dev>
In-Reply-To: <56340@nixpkgs.nixlore.dev>
References: <56340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56340#issuecomment-466980720
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, according to https://linux.die.net/man/5/sshd_config, `ListenAddress` parameter in sshd understands `[ipv6]:port` notation as well, so I'm not sure if we need to patch this.
