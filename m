From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] voxtype: add OSD frontends, fix PATH wrapping, enable upstream features
Date: Tue, 01 Sep 2026 23:00:42 +0000
Message-ID: <542882.r5083878803@nixpkgs.nixlore.dev>
In-Reply-To: <542882@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882#pullrequestreview-5083878803
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260901230042.jXlp3G75SKROoYiYUW3v4ZZM6UdJBCB0FDAoT4jwdHk@z>

Approved.

nixpkgs-review: voxtype, voxtype-onnx, voxtype-vulkan all build on x86_64-linux. Confirmed the voxtype-vulkan build compiles with --features=gpu-vulkan,osd-gtk4, ships bin/voxtype-osd-gtk4, and unit tests pass (frontend_default_is_gtk4, build_child_args_no_op_for_gtk4_supervised). The --prefix PATH : "$out/bin" fix ensures the daemon can find its own OSD binaries.

Reviewed-by: repparw <repparw@users.noreply.github.com>
