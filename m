From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_9: disable failing tests on 32-bit ARM
Date: Sat, 09 Nov 2019 22:58:44 +0000
Message-ID: <73083.c552145327@nixpkgs.nixlore.dev>
In-Reply-To: <73083@nixpkgs.nixlore.dev>
References: <73083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73083#issuecomment-552145327
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit that disables the `frem.ll` test on armv6l, like in #73084, because I tested LLVM 9 and found it had the same issue as LLVM 7.
