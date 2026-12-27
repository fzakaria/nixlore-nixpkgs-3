From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: MetadataCheck related build failures
Date: Sun, 27 Dec 2026 13:34:55 +0000
Message-ID: <608011.c8121568795@nixpkgs.nixlore.dev>
In-Reply-To: <608011@nixpkgs.nixlore.dev>
References: <608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608011#issuecomment-8121568795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PSA: the `python3Packages` set in particular has a requirement that the `pname` and the attribute path must match: https://github.com/NixOS/nixpkgs/blob/08ac72cbed1a9c80793a85c0cc28c4596ef1896a/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
