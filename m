From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootfs tarball
Date: Thu, 13 Oct 2016 18:52:08 +0000
Message-ID: <19522.c253604474@nixpkgs.nixlore.dev>
In-Reply-To: <19522@nixpkgs.nixlore.dev>
References: <19522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19522#issuecomment-253604474
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, indeed we actually generate those: http://hydra.nixos.org/build/42024611. But it is not used by the ISO image build, it's something separate (and quite likely not covered by any NixOS tests).
