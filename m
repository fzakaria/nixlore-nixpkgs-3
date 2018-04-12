From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: apply platform config to cross system
Date: Thu, 12 Apr 2018 13:11:47 +0000
Message-ID: <38818.c380799784@nixpkgs.nixlore.dev>
In-Reply-To: <38818@nixpkgs.nixlore.dev>
References: <38818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38818#issuecomment-380799784
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 I'm curious, what's your use case for changing `platform`? If it's for changing the defconfig for when building the kernel, this should really be moved to the kernel expressions itself one day. I have a WIP branch for that at https://github.com/NixOS/nixpkgs/compare/master...dezgeg:defconfig-in-kernel-pkg?expand=1, hopefully one day I get to debug why it fails at runtime.
