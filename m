From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Tue, 24 Nov 2020 11:50:25 +0000
Message-ID: <83049.c732899497@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-732899497
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In light of recent binary cache lags I'm strongly in favor of keeping a channel (and a related Nixpkgs branch like `nixos-unstable` branch on this repository - maybe named `nixos-unstable-aarch64`?) strictly for aarch64 - both so the builds won't block channel advances for x86_64, and so we could monitor more aarch64-related things - for example, `rspamd` was broken on aarch64-unstable for sometime - the issue was on tracker (filed by me) and fixed also by me, since apparently nobody else noticed it? (probably I'm the crazy one here - running a Raspberry Pi 4 as a production machine)

I started starring some aarch64 jobs on Hydra so I could monitor them, but a separate whole channel will be better IMO.
