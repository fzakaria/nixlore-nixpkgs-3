From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkOverridable: Use functors to allow overridable functions
Date: Fri, 09 Jan 2015 18:43:37 +0000
Message-ID: <5672.c69378659@nixpkgs.nixlore.dev>
In-Reply-To: <5672@nixpkgs.nixlore.dev>
References: <5672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5672#issuecomment-69378659
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me see whether I understand this correctly ... with this patch we could make the `mkDerivation` function overridable, and then we could override the `jailbreak-cabal` argument to that function instead of replacing the `jailbreak-cabal` attribute in the package set. Is that right?
