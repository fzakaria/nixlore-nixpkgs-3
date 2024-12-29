From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 29 Dec 2024 17:04:20 +0000
Message-ID: <69414.c2564783354@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2564783354
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't really made my work public to a wider audience yet since it is a toy project right now and very much work in progress. The idea was to completely rewrite the container module in order to simplify it with mandatory networkd support and, at least initially, only declarative and ephemeral containers.

@m1cr0man Yeah, happy to sync. I have looked at your work before I started my rewrite and I don't think there is too much duplication actually. I was a bit overwhelmed to review @Ma27's and your changes and sought for a simpler solution that would fit my personal use case. So nothing against both of your work, I just wanted to play a bit more with nspawn without all the abstractions we already have. It is not my intention to force a rewrite but gain experience how to integrate with nspawn/networkd in the most elegant way. If we decide that refactoring the existing NixOS containers is the best way forward, I'm all in of course. :+1:
