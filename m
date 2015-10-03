From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add debug builds support
Date: Sat, 03 Oct 2015 13:59:12 +0000
Message-ID: <10202.c145250672@nixpkgs.nixlore.dev>
In-Reply-To: <10202@nixpkgs.nixlore.dev>
References: <10202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10202#issuecomment-145250672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very new. I plan to pick some packages to use it soon by default (down from mass-rebuild ones such as glibc). However, IMO it should be hand-checked per-package, as the packages may strip by themselves, and it likely increases link-time memory requirements (by multiples), etc.
