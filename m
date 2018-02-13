From: "pallavagarwal07" <pallavagarwal07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Tue, 13 Feb 2018 13:34:03 +0000
Message-ID: <32659.c365267781@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-365267781
X-GitHub-Login: pallavagarwal07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
I have passed --option max-jobs 40 on the command line.
I think the issue may be that I am using xargs to ensure that I don't pass too many paths on the command line (argument list too long error). Is there a way to read the paths to be copied from a file, so as to pass them all at once?
