From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: quote variables
Date: Mon, 20 Nov 2017 00:01:42 +0000
Message-ID: <31497.c345561573@nixpkgs.nixlore.dev>
In-Reply-To: <31497@nixpkgs.nixlore.dev>
References: <31497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31497#issuecomment-345561573
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed all usages of makeWrapper / wrapProgram in Nixpkgs and found 6 additional expressions that had to be updated in fb703ad1173abe80740e846b10e448d7c7f1d87c (and eb3d20761169696f78bfd40afb92ab099c7507a3). It is not unlikely that when this reaches master there will be a couple runtime breakages invisible on Hydra and missed during the manual review.
