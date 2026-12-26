From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passt: enable structuredAttrs
Date: Sat, 26 Dec 2026 11:46:58 +0000
Message-ID: <607344.c8092187348@nixpkgs.nixlore.dev>
In-Reply-To: <607344@nixpkgs.nixlore.dev>
References: <607344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607344#issuecomment-8092187348
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures are already present on Hydra.

I don't really see the point of wasting the compute when the CA hash of the package is the same.
