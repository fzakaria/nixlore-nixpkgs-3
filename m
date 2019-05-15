From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msr-tools: nixos module to avoid CPU throttling
Date: Wed, 15 May 2019 19:53:18 +0000
Message-ID: <29764.c492799582@nixpkgs.nixlore.dev>
In-Reply-To: <29764@nixpkgs.nixlore.dev>
References: <29764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29764#issuecomment-492799582
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some [similar work](https://github.com/NixOS/nixos-hardware/blob/master/common/pc/laptop/cpu-throttling-bug.nix) in nixos-hardware by now.
This is better suited for this repo and it can probably re-use the common base.
