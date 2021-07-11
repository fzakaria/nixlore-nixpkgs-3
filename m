From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] really check requiredKernelConfig
Date: Sun, 11 Jul 2021 05:02:44 +0000
Message-ID: <69013.c877741959@nixpkgs.nixlore.dev>
In-Reply-To: <69013@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013#issuecomment-877741959
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this PR is not accepted, should `system.requiredKernelConfig` be removed then?
It is used across nixpkgs but has no effect and that is confusing
