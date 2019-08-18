From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Sun, 18 Aug 2019 22:20:42 +0000
Message-ID: <66496.c522361211@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-522361211
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did removed `mkKubernetes` as you can change source with `overrideDerivations`. We do not have explicit build functions for versions exposed in other packages that expose multiple versions like openssl.
