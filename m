From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New package: vault
Date: Fri, 26 Jun 2015 06:25:37 +0000
Message-ID: <8511.c115540169@nixpkgs.nixlore.dev>
In-Reply-To: <8511@nixpkgs.nixlore.dev>
References: <8511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8511#issuecomment-115540169
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine to use up to date dependencies as long as everything builds and the tests pass. Pinning dependencies has the issue of sitting on old and potentially vulnerable versions of software, when we could otherwise have an automated vetting process.
