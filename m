From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: 1.20171029 -> 1.20180328
Date: Wed, 04 Apr 2018 13:08:15 +0000
Message-ID: <38400.c378593406@nixpkgs.nixlore.dev>
In-Reply-To: <38400@nixpkgs.nixlore.dev>
References: <38400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38400#issuecomment-378593406
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should then drop the stuff in hardfp/opt/vc in the firmware package.

It is dropped on master.

> And raspberry-tools should maybe be split up into tools and libs.

That is probably not feasible given that it's one CMake project that builds both of them. But if you do know a better name than `raspberrypi-tools` (or a name that some other distro uses for them) we can still rename the package.
