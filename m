From: "HariAmoor-professional" <HariAmoor-professional@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc should just be another library
Date: Tue, 27 Jun 2023 10:36:53 +0000
Message-ID: <26004.c1609242254@nixpkgs.nixlore.dev>
In-Reply-To: <26004@nixpkgs.nixlore.dev>
References: <26004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26004#issuecomment-1609242254
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do this with `zig cc`, which uses [Ziglang](https://zig.news/kristoff/compile-a-c-c-project-with-zig-368j) to bootstrap CC and CXX? This adds a lot of benefits for hermeticity.
