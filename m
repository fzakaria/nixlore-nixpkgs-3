From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] docbook-xsl-{nons,ns}: migrate to by-name, convert hashes to SRI, inline suffixes
Date: Thu, 24 Dec 2026 23:40:14 +0000
Message-ID: <606956.c8049765415@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956#issuecomment-8049765415
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224234014.tJe1ZSEXwbXpxwsChK7duiLvkiMxIm1G7Ssw6IKa7zo@z>

>     * Note: compared to the previous `default.nix`, `preFixup` (`chmod a-x` on `dbtoepub` and `pdf2index`) and `passthru.pdf2index` are not present in the split derivations.

Why would you undo that recent change?
