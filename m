From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.dpdk: 16.07 -> 16.11
Date: Mon, 28 Nov 2016 10:25:40 +0000
Message-ID: <20642.c263235447@nixpkgs.nixlore.dev>
In-Reply-To: <20642@nixpkgs.nixlore.dev>
References: <20642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20642#issuecomment-263235447
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing has changed. odp-dpdk fails to build against our default kernel with this PR (it already breaks against `latest`), so that's a blocking regression I guess, though I'm unclear on what the relationship between these packages really is (my only concern was reducing build failures, I have no particular interest in this package).
