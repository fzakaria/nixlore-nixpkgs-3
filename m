From: "jfaure" <jfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Thu, 05 Dec 2019 14:28:42 +0000
Message-ID: <66601.c562152452@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-562152452
X-GitHub-Login: jfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got render offloading to mostly work, I had to enable `hardware.nvidia.modesetting`

unfortunately nvtop errors with `Impossible to initialize nvidia nvml : Driver/Library version mismatch`, any idea why that is ?
Also this PR has been in stasis for months now, what are we waiting for ?
