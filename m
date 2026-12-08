From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 05:35:02 +0000
Message-ID: <598757.c7507186864@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#issuecomment-7507186864
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208053502.6VRkbRUzurrB2OUKoADEkMpmoJPMU35EsNJLWdCOoLQ@z>

Thanks, doing that now.

I actually hit this bug, cos this is ROCM 10.0, and I managed to land this PR into 10.1, after >128 days
[https://github.com/ROCm/rocm-systems/pull/4936](https://github.com/ROCm/rocm-systems/pull/4936,)

I will just work around this for now, because I know is bug.  Nothing wrong with the nix

Once ROCM 10.0 is landed, it will be easy to upgrade to 10.1 and 10.2
