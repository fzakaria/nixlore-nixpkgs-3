From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 25 Sep 2020 08:00:45 +0000
Message-ID: <79370.c698785392@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-698785392
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmplt It contains cross compilation parts and it works for me with mainline kernels (yes I'm mostly using `armv7l`, will test on `aarch64` as well). Do you use it with mainline kernel or `_rpi` one? I've seen similar errors with `_rpi` kernel.
