From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: init at 1.3
Date: Thu, 16 Jan 2020 13:16:39 +0000
Message-ID: <73815.c575146228@nixpkgs.nixlore.dev>
In-Reply-To: <73815@nixpkgs.nixlore.dev>
References: <73815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73815#issuecomment-575146228
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the kernel doesn't provide `cpuid.h` for `aarch64`. Maybe adding `llvmPackages.libclang` to `nativeBuildInputs` can resolve this?

Or we can just mark `aarch64` as `broken`.
