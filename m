From: "mandeepsan" <mandeepsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Mon, 30 Nov 2026 14:19:49 +0000
Message-ID: <584562.c7281202151@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7281202151
X-GitHub-Login: mandeepsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130141949.RR9QCWAnTwcRoGR584kM_yhBwPr0ZUyhue0o_rOwYpI@z>

@schembriaiden  Thanks for the follow-up! I tried the cached `2026.48.2` build (`6ee35dd`) on my Debian 13 GNOME setup with Intel UHD 620, using `nixGLIntel nixVulkanIntel` in that order and `LADYBIRD_SANDBOX_DEBUG=1`.

`about:support` still shows `gpu_painting` as **Enabled** for the compositor, and I don’t see the CPU-painting banner. I checked the new log too. The `drirc.d` refusal is gone. The `libgcc` metadata refusal still shows up, as you expected, and GPU painting worked during the test.

Thanks for sticking with this and getting it working!
