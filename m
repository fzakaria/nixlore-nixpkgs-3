From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 21 May 2019 11:32:46 +0000
Message-ID: <60985.c494353028@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-494353028
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Regarding `LD_LIBRARY_PATH`: I'm very much in favor of dropping it but have a gut feeling it would break something ;) I'll run a rebuild with this on my machine later. If it works okay too we could merge and fix breakages as they appear. @vcunat maybe you remember any problems w.r.t. replacing `LD_LIBRARY_PATH` with `RUNPATH`? We discussed `LD_LIBRARY_PATH` and OpenGL before.
