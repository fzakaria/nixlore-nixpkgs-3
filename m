From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix build for proot on aarch64
Date: Sun, 01 Oct 2017 13:43:32 +0000
Message-ID: <29985.c333377556@nixpkgs.nixlore.dev>
In-Reply-To: <29985@nixpkgs.nixlore.dev>
References: <29985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29985#issuecomment-333377556
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has implemented aarch64 differently: https://github.com/proot-me/PRoot/commits/master/src/loader/assembly-arm64.h . I'd suggest updating proot to `master` or to https://github.com/proot-me/PRoot/commit/afe225dc because it is the latest maintenance commit. What do you think?
