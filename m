From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Mon, 16 Sep 2019 21:16:24 +0000
Message-ID: <66496.c531961674@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-531961674
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose kops arbitrarily, and agree it should not be given any special status. We should probably just include the latest patch versions of the last three minor versions, which are supported as per the k8s documentation: https://kubernetes.io/docs/setup/release/version-skew-policy/#supported-versions

It would seem to me those three versions ought to be supported by the module as well.

I still very much want an easy way to build specific versions locally, whether via generic builder or overrides. Perhaps this is already addressed by #67563

Thoughts?
