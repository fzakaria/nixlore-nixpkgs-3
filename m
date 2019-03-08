From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] facter: 3.12.3 -> 3.13.0
Date: Fri, 08 Mar 2019 18:42:46 +0000
Message-ID: <56641.c471032762@nixpkgs.nixlore.dev>
In-Reply-To: <56641@nixpkgs.nixlore.dev>
References: <56641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56641#issuecomment-471032762
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code here specifically doesn't support ARM:
https://github.com/puppetlabs/libwhereami/blob/61624edb4ef4132ccf206ee4b81db715bb1a356a/lib/src/sources/cpuid_source.cc#L10-L25
