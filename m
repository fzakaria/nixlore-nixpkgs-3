From: "kwschulz" <kwschulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.cable_modem_monitor: 3.14.1 -> 3.14.15
Date: Sat, 19 Dec 2026 00:27:40 +0000
Message-ID: <602148.c7857350552@nixpkgs.nixlore.dev>
In-Reply-To: <602148@nixpkgs.nixlore.dev>
References: <602148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602148#issuecomment-7857350552
X-GitHub-Login: kwschulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream author here. Thanks for packaging Cable Modem Monitor and keeping it current, including through the betas! 3.14.15 is the current stable release, so this bump looks right to me.

A heads-up for the next update: versions move to calendar numbering. The first beta is out as `v2027.1.0-beta.1` on GitHub, with `solentlabs-cable-modem-monitor-core` and `-catalog` at `2027.1.0b1` on PyPI. Betas keep the `vYYYY.M.P-beta.N` tag form. The release notes are at https://github.com/solentlabs/cable_modem_monitor/releases/tag/v2027.1.0-beta.1

For anything about Cable Modem Monitor itself, including modem support, please open an issue: https://github.com/solentlabs/cable_modem_monitor/issues/new/choose
