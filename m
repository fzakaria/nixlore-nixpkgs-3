From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle-2.12 on Linux to find libstdc++.so.6 reference.
Date: Fri, 01 Apr 2016 17:29:41 +0000
Message-ID: <14326.c204479894@nixpkgs.nixlore.dev>
In-Reply-To: <14326@nixpkgs.nixlore.dev>
References: <14326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14326#issuecomment-204479894
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully last update. Thanks for your patience. Verified that the derivation doesn't depend on patchelf on x86_64-darwin and the built gradle works on x86_64-darwin, i686-linux and x86_64-linux.
