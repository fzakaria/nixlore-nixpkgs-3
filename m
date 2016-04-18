From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages: remove kernelHeaders
Date: Mon, 18 Apr 2016 11:35:49 +0000
Message-ID: <14784.c211341038@nixpkgs.nixlore.dev>
In-Reply-To: <14784@nixpkgs.nixlore.dev>
References: <14784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14784#issuecomment-211341038
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I say patching I don't mean updating the kernel, I'm aware that could change the API.

According to https://www.kernel.org/doc/Documentation/kbuild/headers_install.txt they are always backwards compatible, so it should be okay just use the newest header package.
