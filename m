From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] travis: sudo: true, to gain 4G of RAM, as per @domenkozar suggestion to fix #24200
Date: Fri, 24 Mar 2017 11:22:44 +0000
Message-ID: <24258.c288997531@nixpkgs.nixlore.dev>
In-Reply-To: <24258@nixpkgs.nixlore.dev>
References: <24258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24258#issuecomment-288997531
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why @matthewbauer switched to container based infrastructure in 95b28da3536, but it did decrease ram significantly. Maybe that should be noted as a comment.
