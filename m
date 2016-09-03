From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk: 16.04 -> 16.07, fix build against linux 4.7
Date: Sat, 03 Sep 2016 18:03:27 +0000
Message-ID: <18256.c244561075@nixpkgs.nixlore.dev>
In-Reply-To: <18256@nixpkgs.nixlore.dev>
References: <18256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18256#issuecomment-244561075
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ach, this breaks odp-dpdk. Bumping odp-dpdk to latest HEAD fixes it.
