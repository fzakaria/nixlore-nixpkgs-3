From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] facetimehd: PCIe webcam support for Macbooks
Date: Thu, 04 Feb 2016 03:34:15 +0000
Message-ID: <12038.c179599985@nixpkgs.nixlore.dev>
In-Reply-To: <12038@nixpkgs.nixlore.dev>
References: <12038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12038#issuecomment-179599985
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttonelli  thanks for testing and pointing out bdc_pci which I've also blacklisted in configuration.nix.

Anyways, I just added a commit that automatically blacklists it.
