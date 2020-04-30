From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: GZIP timestamps
Date: Thu, 30 Apr 2020 11:23:20 +0000
Message-ID: <86348.c621772916@nixpkgs.nixlore.dev>
In-Reply-To: <86348@nixpkgs.nixlore.dev>
References: <86348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86348#issuecomment-621772916
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second that. The Debian manpage also says, they tried adding a similar hook but that 
> made many maintainers grumpy. *sigh*
AFAIK Nix maintainers are a cheery folk, so we could give it a try. :)

Archives are a pain for reproducible builds, with `cpio` the worst I encountered yet.
