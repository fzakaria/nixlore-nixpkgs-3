From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Wed, 14 Mar 2018 17:02:44 +0000
Message-ID: <36948.c373098472@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-373098472
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, better not do such experiments directly on 18.03 anymore.  _After_ it's confirmed that this works good, we can cherry-pick it in 18.03.  We may have a separate temporary jobset if you think there's a risk of mass breakage, but I suppose it won't be that risky.
