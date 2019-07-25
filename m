From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Thu, 25 Jul 2019 20:22:26 +0000
Message-ID: <62635.c515199813@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-515199813
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've refactored this again locally. I've got it to where it can replicate images across all regions, etc, but I'm frankly losing any interest in supporting anything related to Azure. See this issue for an example of one of the many reasons: https://github.com/Azure/azure-cli/issues/10041#issuecomment-515182965
