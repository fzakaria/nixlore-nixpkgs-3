From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_7.compiler-rt fails to produce output path on armv7l
Date: Sat, 09 May 2020 18:24:48 +0000
Message-ID: <87266.c626216737@nixpkgs.nixlore.dev>
In-Reply-To: <87266@nixpkgs.nixlore.dev>
References: <87266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87266#issuecomment-626216737
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does CMAKE_C_COMPILER_TARGET have any importance outside the build process?

I don't think it does. It's possible it sets `-marmhf`in compiler calls, but that is considered equivalent to `-marmv7l`.
