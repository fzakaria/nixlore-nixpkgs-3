From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wireguard: stable backports
Date: Sat, 01 Jun 2019 14:46:01 +0000
Message-ID: <62400.c497950673@nixpkgs.nixlore.dev>
In-Reply-To: <62400@nixpkgs.nixlore.dev>
References: <62400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62400#issuecomment-497950673
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:

If you want to backport the retries=infinity thing, you could also just add that to the existing systemd unit, but without your fancy new unit-per-peer stuff that probably shouldn't be backported.
