From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg1compat: fix compatibility with gnupg20
Date: Sat, 06 Oct 2018 18:21:26 +0000
Message-ID: <47977.c427595705@nixpkgs.nixlore.dev>
In-Reply-To: <47977@nixpkgs.nixlore.dev>
References: <47977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47977#issuecomment-427595705
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the original version of this PR allowed 1compat to **build**, it didn't actually **work correctly** with 2.0 (as it was completely rewritten to assume `gpg` rather than `gpg2` as of e34ce9d1c551fb43742aada6bb43ccb1a52e64a1).

ping: @lsix
