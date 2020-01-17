From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 80: sudo-1.8.28: 2 advisories
Date: Fri, 17 Jan 2020 12:54:52 +0000
Message-ID: <77272.c575614611@nixpkgs.nixlore.dev>
In-Reply-To: <77272@nixpkgs.nixlore.dev>
References: <77272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77272#issuecomment-575614611
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NEWS and commits messages have some `runas` mentions, so I assumed (some of) those fix the CVEs, but I didn't investigate in detail.  These vulnerabilities are not listed on [otherwise active page](https://www.sudo.ws/security.html), so it's possible upstream doesn't consider them serious enough to explicitly mark them.
