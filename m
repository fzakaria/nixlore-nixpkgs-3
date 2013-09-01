From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Sun, 01 Sep 2013 12:42:10 +0000
Message-ID: <895.c23624160@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-23624160
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used chromium from nixpkgs before i had nixos installed.
On Sep 1, 2013 2:28 PM, "Mathijs Kwik" notifications@github.com wrote:

> I don't fully understand the XFS part. What happens if you turn on
> USER_NS? Will it break XFS? Or just work for everyone, except for XFS
> users? I mean I'm pretty sure vfat will not be supporting user namespaces
> either :)
> 
> Seccomp is probably not very invasive, so I'm all for adding it to the
> standard kernel.
> 
> The sandbox path hacking to get setuid going sounds like a lot of work,
> but if you need it for chromium 30 anyway, I guess there's no reason not
> to. Of course by pointing to paths outside the store (for setuid) it will
> break for non-nixos users. But I'm not sure any of them use nixpkgs
> chromium anyway.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/895#issuecomment-23623953
> .
