From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker network / socket issues
Date: Sun, 14 Feb 2016 20:22:03 +0000
Message-ID: <11478.c183968847@nixpkgs.nixlore.dev>
In-Reply-To: <11478@nixpkgs.nixlore.dev>
References: <11478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11478#issuecomment-183968847
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in my case it just takes a few moments(~20seconds) to start-up, you
can just wait a bit and it will start.

On Sun, Feb 14, 2016 at 1:11 PM Christopher Martin notifications@github.com
wrote:

> Likewise, I just moved from 15.09 to unstable, and had to set virtualisation.docker.socketActivation
> = false; to get Docker working again.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/11478#issuecomment-183880642.
