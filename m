From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Filesystems assertion
Date: Fri, 28 Nov 2014 12:39:26 +0000
Message-ID: <5164.c64889843@nixpkgs.nixlore.dev>
In-Reply-To: <5164@nixpkgs.nixlore.dev>
References: <5164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5164#issuecomment-64889843
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would make more sense to not just provide an assertion, but
handle common case filesystems and include the needed mount.<fstype>
binaries.
On Nov 28, 2014 4:15 AM, "Arseniy Seroka" notifications@github.com wrote:

> If it is a good idea, I will do it. So I need a feedback :)
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5164#issuecomment-64888008.
