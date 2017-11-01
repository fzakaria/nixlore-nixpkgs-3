From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotrace: mark as insecure
Date: Wed, 01 Nov 2017 04:11:44 +0000
Message-ID: <30988.c340973553@nixpkgs.nixlore.dev>
In-Reply-To: <30988@nixpkgs.nixlore.dev>
References: <30988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30988#issuecomment-340973553
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the `knownVulnerabilties` will introduce silent breakage, but an unmaintained application with 52 related CVE's I think is a good reason to use that attribute. I also think we should just remove this completely after 18.03.
