From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8125: 9.003.02 -> 9.003.05
Date: Wed, 29 Apr 2020 14:55:59 +0000
Message-ID: <85669.c621265172@nixpkgs.nixlore.dev>
In-Reply-To: <85669@nixpkgs.nixlore.dev>
References: <85669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85669#issuecomment-621265172
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the `linuxPackages_latest` and `linuxPackages_5_6` are expected to fail because r8125 hasn't been updated for that kernel yet. Not sure about `linuxPackages_xen_dom0_hardened`.
