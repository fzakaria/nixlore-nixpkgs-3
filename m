From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Mon, 06 May 2019 16:22:07 +0000
Message-ID: <60985.c489681959@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-489681959
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think `LD_LIBRARY_PATH` may still be needed for libcuda, which does not have a dispatch library (AFAIK). So for now I am hesitant to remove it. For the future we could think up some solution maybe.
