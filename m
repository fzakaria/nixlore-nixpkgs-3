From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable memory hotplug support
Date: Thu, 17 Jan 2019 09:51:18 +0000
Message-ID: <54095.c455109902@nixpkgs.nixlore.dev>
In-Reply-To: <54095@nixpkgs.nixlore.dev>
References: <54095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54095#issuecomment-455109902
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel config is already too big IMHO so not too fond of enabling even more features.
Maybe we need to have different configs for the kernel (normal/full) to have the cache working for everyone. Otherwise with this https://github.com/NixOS/nixpkgs/pull/42838, enabling VMware could update the kernel config.
