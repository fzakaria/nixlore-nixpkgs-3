From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: apply four security fixes from upstream
Date: Thu, 20 Aug 2015 05:30:11 +0000
Message-ID: <9325.c132898295@nixpkgs.nixlore.dev>
In-Reply-To: <9325@nixpkgs.nixlore.dev>
References: <9325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9325#issuecomment-132898295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehm, Hydra timeouted during the last two staging evaluations, which is rather bad outlook (it evaluates after >24h). I've seen quite a lot of eval timeouts lately &ndash; wouldn't it be better to increase the bound, especially when evaluations are so seldom?
