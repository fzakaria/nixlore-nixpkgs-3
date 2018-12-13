From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxxabi: also install libc++abi.a
Date: Thu, 13 Dec 2018 20:15:23 +0000
Message-ID: <51960.c447105811@nixpkgs.nixlore.dev>
In-Reply-To: <51960@nixpkgs.nixlore.dev>
References: <51960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51960#issuecomment-447105811
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't touched `llvmPackages_3*` because they look like they require more work — `llvmPackages_3*.libcxx` doesn't seem to build static libraries either.
