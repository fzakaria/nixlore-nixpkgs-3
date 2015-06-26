From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New package: vault
Date: Fri, 26 Jun 2015 13:29:22 +0000
Message-ID: <8511.c115686552@nixpkgs.nixlore.dev>
In-Reply-To: <8511@nixpkgs.nixlore.dev>
References: <8511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8511#issuecomment-115686552
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Jun 25, 2015 at 11:25:42PM -0700, William A. Kennington III wrote:

> It should be fine to use up to date dependencies as long as everything
> builds and the tests pass. Pinning dependencies has the issue of sitting
> on old and potentially vulnerable versions of software, when we could
> otherwise have an automated vetting process.

few more questions:

1 How I can build https://github.com/hashicorp/terraform which provide more
than one binary? (they use gox to determine what paths need to be built)

2 Should we propagate `vault` (and `terraform`) from goPackages to pkgs
(like consul does)

3 Should we add meta to go packages.

4 How I can query packages, already added in goPackages with their `import path`
