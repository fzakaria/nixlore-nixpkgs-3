From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2026.21 -> 2026.24.2
Date: Tue, 08 Dec 2026 14:52:31 +0000
Message-ID: <590056.r6243031398@nixpkgs.nixlore.dev>
In-Reply-To: <590056@nixpkgs.nixlore.dev>
References: <590056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590056#pullrequestreview-6243031398
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208145231.jknWECVnxLsNhp3sX0hCRAXMkv1Ypt9rq1XyiG1VQdQ@z>

This update causes a regression where shaders that don't use OptiX fail to compile when the target advertises `optix_coopvec`, caused by shader-slang/slang#14560. We may want to wait for shader-slang/slang#14918 to avoid this regression.
