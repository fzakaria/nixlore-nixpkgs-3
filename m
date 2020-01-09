From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 80: gcc-9.2.0: 1 advisory
Date: Thu, 09 Jan 2020 10:51:29 +0000
Message-ID: <77260.c572506798@nixpkgs.nixlore.dev>
In-Reply-To: <77260@nixpkgs.nixlore.dev>
References: <77260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77260#issuecomment-572506798
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem only affects the POWER9 backend of gcc < 10.
Since powerpc is considered 'exotic' in the tiered support RFC, we can close this issue: https://github.com/7c6f434c/rfcs/blob/platform-support-tiers/rfcs/0046-platform-support-tiers.md
