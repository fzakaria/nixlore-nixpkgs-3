From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Mon, 16 Mar 2015 02:15:47 +0000
Message-ID: <3594.c81351802@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-81351802
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i will take time tomorrow(today to be more precise) to fix this, if i
don't figure it out, i will revert it in a way that it will not break all
nodePackages.
On Mar 15, 2015 9:04 PM, "Domen Kožar" notifications@github.com wrote:

> I can evaluate master with reverting b2fdcf8
> https://github.com/NixOS/nixpkgs/commit/b2fdcf801ce08bf0c44e63bafe8ae2c720704da7,
> without that it gets killed by OOM (8GB of ram).
> 
> @offlinehacker https://github.com/offlinehacker I'm reverting the
> commit if you don't find a reasonable argument/solution in a day. We
> haven't updated unstable channel in 17 days and nixpkgs in 40 days. This is
> slowing down development of NixOS project quite a bit.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-81219082.
