From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix patch
Date: Sun, 07 Apr 2019 14:47:41 +0000
Message-ID: <59112.c480596766@nixpkgs.nixlore.dev>
In-Reply-To: <59112@nixpkgs.nixlore.dev>
References: <59112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59112#issuecomment-480596766
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: `patch` didn't throw an error and failed silently while `git apply` immediately returned an error
