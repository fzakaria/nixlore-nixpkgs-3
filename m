From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 6.18 -> 7.3
Date: Thu, 24 Dec 2026 22:47:05 +0000
Message-ID: <604885.c8048613632@nixpkgs.nixlore.dev>
In-Reply-To: <604885@nixpkgs.nixlore.dev>
References: <604885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604885#issuecomment-8048613632
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @zowoq :) 
A later kernel fixes an issue I encounter, and while researching i noticed that 7.3 in [Nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/kernel/kernels-org.json) is marked as non-LTS, while it's considered a long term release on [kernel.org](https://www.kernel.org/category/releases.html). Should that json file be updated to reflect the lts status, or was this intentionally omitted?
