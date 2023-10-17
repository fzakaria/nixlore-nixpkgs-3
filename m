From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Tue, 17 Oct 2023 09:24:52 +0000
Message-ID: <76233.c1766023804@nixpkgs.nixlore.dev>
In-Reply-To: <76233@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#issuecomment-1766023804
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if it would make sense to also introduce `nvidiaCudaRedist`: I think we'd be overriding its `url` on a per-derivation basis anyway, because nowadays NVidia ships a copy with every component, e.g. for cudart: https://developer.download.nvidia.com/compute/cuda/redist/cuda_cudart/LICENSE.txt

@tbenst would you like to finish and merge this PR, or would you like me to take over? The main outcome I want is make https://search.nixos.org display the notice instead of the un-clickable "Unfree"
