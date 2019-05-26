From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Sun, 26 May 2019 15:50:00 +0000
Message-ID: <56199.c496010784@nixpkgs.nixlore.dev>
In-Reply-To: <56199@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#issuecomment-496010784
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa 18 is very buggy with some vega cards and leads to GPU crashes while vulkan is enabled. I've got a temporary fix for myself (disable vulkan at build time), but I'd very much like this to be merged for everybody since upgrading mesa is the way better solution.
