From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Thu, 12 Jul 2018 12:54:34 +0000
Message-ID: <39232.c404502148@nixpkgs.nixlore.dev>
In-Reply-To: <39232@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#issuecomment-404502148
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg new != secure though, e.g. The NIST ones which were added not too long ago "can't be trusted" according to the article. Also new algs might be experimental and not heavily tested. If openssh only adds new ones to the defaults when they have been well reviewed, I'm onboard with that idea.
