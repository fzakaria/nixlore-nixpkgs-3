From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Tue, 01 Oct 2019 04:42:24 +0000
Message-ID: <24697.c536860955@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-536860955
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the reference, I have noticed that `clang --sysroot=/path` does not look for headers in `/path/usr/include` (as it usually does) since this change: https://github.com/NixOS/nixpkgs/commit/507d65d7d4f195ecd5b08ee5d24f6e96924f7b1c
