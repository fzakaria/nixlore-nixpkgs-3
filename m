From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: fix crashes by bundling tevent
Date: Fri, 30 Sep 2016 07:26:59 +0000
Message-ID: <19062.c250678215@nixpkgs.nixlore.dev>
In-Reply-To: <19062@nixpkgs.nixlore.dev>
References: <19062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19062#issuecomment-250678215
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I see: ldb is the only other user of tevent in nixpkgs and samba4 is the only ldb user. I don't know what other libraries might be risky.
