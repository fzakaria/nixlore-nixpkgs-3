From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Fri, 04 Dec 2026 15:03:23 +0000
Message-ID: <596488.c7415267164@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7415267164
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204150323.R1H-E5LNGfMXnJplGLvmErqZj6GPKcY_bqI3r6poKBw@z>

> Nice, I’ll clean up this pkg if upstream is merged

I should hopefully get the PR opened later today. I ended up also having to fix MinGW LLVM support in Nixpkgs, which took some extra time, but we will be able to build both FEX and Wine with LLVM from Nixpkgs.

See below for a screenshot running Vulkan Caps Viewer from the Vulkan SDK on x86_64. This is using Wine and FEX built with LLVM 23 from Nixpkgs. Thanks for your work on this!

https://github.com/user-attachments/assets/5abe6e4c-80ec-4dc5-bdc1-cafdbda662d5
