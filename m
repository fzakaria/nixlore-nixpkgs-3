From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagios: various improvements
Date: Fri, 27 Dec 2019 13:33:52 +0000
Message-ID: <76551.r336768888@nixpkgs.nixlore.dev>
In-Reply-To: <76551@nixpkgs.nixlore.dev>
References: <76551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76551#pullrequestreview-336768888
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for listing yourself as a maintainer! I was recently thinking we should remove the module because it is so unmaintained!

This change looks good. Just one minor nitpick.

Do you have any motivation either in this PR or a future PR to write a NixOS test? This has always been a sticky point for me when making changes to the `nagios` module or packages in NixOS, and I always thought a NixOS module would be really cool  for `nagios` as it could demonstrate a fair bit.

Gosh now that I think about it... a `zabbix` test might be pretty cool too, right @mmahut :wink: (just razzing :smile:)
