From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cygwin.newlib-cygwin: fix build with GCC 16
Date: Tue, 22 Dec 2026 02:19:08 +0000
Message-ID: <605774.r6451956018@nixpkgs.nixlore.dev>
In-Reply-To: <605774@nixpkgs.nixlore.dev>
References: <605774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605774#pullrequestreview-6451956018
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!  I haven't done any work on cygwin for a while.  Feel free to get in touch if there's anything I can help with.

It looks like the cross-trunk jobs are all failing:

https://hydra.nixos.org/job/nixpkgs/cross-trunk/x86_64-cygwin.hello.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/cross-trunk/bootstrapTools.x86_64-pc-cygwin.unpack
https://hydra.nixos.org/job/nixpkgs/cross-trunk/x86_64-cygwin.nixVersions.git.x86_64-linux

I also have a bunch of WIP stuff related to cygwin stdenv and system building (both cross and native) at https://github.com/nix-community/nix-cygwin/tree/cygwin-test.

Reviewed-by: corngood <corngood@users.noreply.github.com>
