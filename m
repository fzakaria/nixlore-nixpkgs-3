From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libbitcoin 1.0.10
Date: Fri, 04 Oct 2013 11:13:44 +0000
Message-ID: <964.c25691697@nixpkgs.nixlore.dev>
In-Reply-To: <964@nixpkgs.nixlore.dev>
References: <964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/964#issuecomment-25691697
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, i don't know how to include curl with libbitcoin, now you have have
curl in environment(and not only libbitcoin) for libbitcoin programs to
compile or it does not find curl. Even if i add curl in
propagatedBuildInputs the problem remains.

On Thu, Oct 3, 2013 at 8:35 PM, Vladimír Čunát notifications@github.comwrote:

> It executes the tools found through PATH?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/964#issuecomment-25646255
> .
