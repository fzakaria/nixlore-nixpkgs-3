From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: 2.31.1 -> 2.34
Date: Sat, 23 May 2020 08:33:41 +0000
Message-ID: <86954.c633007444@nixpkgs.nixlore.dev>
In-Reply-To: <86954@nixpkgs.nixlore.dev>
References: <86954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86954#issuecomment-633007444
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, CVEs are reported for 2.31.1: https://github.com/NixOS/nixpkgs/issues/63061  so I wonder if there's a version in-between that fixes them but doesn't break python yet.

EDIT: well, we haven't dealt with these in over a year, so perhaps we can just delay a couple weeks longer :smiling_imp:
