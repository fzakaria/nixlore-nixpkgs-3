From: "connected-mhuanghobbs" <connected-mhuanghobbs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build for gnumach-headers fails on osx 14.5.0
Date: Mon, 07 Nov 2016 21:13:00 +0000
Message-ID: <20243.c258964146@nixpkgs.nixlore.dev>
In-Reply-To: <20243@nixpkgs.nixlore.dev>
References: <20243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20243#issuecomment-258964146
X-GitHub-Login: connected-mhuanghobbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build is failing because of texinfo strictness (see https://dev.openwrt.org/ticket/13039)?
