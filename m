From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Channels not advancing
Date: Sun, 18 Aug 2019 18:18:43 +0000
Message-ID: <66823.c522343536@nixpkgs.nixlore.dev>
In-Reply-To: <66823@nixpkgs.nixlore.dev>
References: <66823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66823#issuecomment-522343536
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I see there that machine `d3bcab1f` is executing lots of jobs for 1d 6h already. Is that stuck as well?

Also, in case of timeout, is build retried on another, more powerful machine? Is build timeout same for all machines? (yeah, those aarch GHC builds)
