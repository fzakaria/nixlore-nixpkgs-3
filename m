From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bumblebee: allow legacy nvidia drivers
Date: Tue, 18 Jun 2019 11:30:54 +0000
Message-ID: <59780.c503064460@nixpkgs.nixlore.dev>
In-Reply-To: <59780@nixpkgs.nixlore.dev>
References: <59780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59780#issuecomment-503064460
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be better to introduce something akin to `hardware.video.nvidia.package` and use it both for NVIDIA module and for Bumblebee module - this way we avoid bumblebee-specific option.
