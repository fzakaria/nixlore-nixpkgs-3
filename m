From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] biber: 2.4 -> 2.5
Date: Wed, 29 Jun 2016 13:53:01 +0000
Message-ID: <16597.c229362295@nixpkgs.nixlore.dev>
In-Reply-To: <16597@nixpkgs.nixlore.dev>
References: <16597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16597#issuecomment-229362295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using github generated archives, IMO it's better to use a `fetchzip` variant, best `fetchFromGitHub` in this case. Otherwise the hashes will likely break from time to time.
