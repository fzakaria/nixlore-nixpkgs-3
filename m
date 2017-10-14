From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Sat, 14 Oct 2017 17:20:00 +0000
Message-ID: <30088.c336650069@nixpkgs.nixlore.dev>
In-Reply-To: <30088@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#issuecomment-336650069
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea if it's safe to enable parallel build with 1.20 again?  Last link I saw: https://github.com/NixOS/nixpkgs/pull/21742 . On larger rebuilds I personally tend to have to wait for rust a lot.  I tried 1.17 with `enableParallelBuilding = true` only once now, on a 16-threaded CPU, no issues &ndash; but even with that the thread utilization was low most of the time (longterm load average like 3 or 5).
