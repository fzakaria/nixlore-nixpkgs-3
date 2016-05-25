From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add zoom-us package: nonfree zoom.us client
Date: Wed, 25 May 2016 20:43:50 +0000
Message-ID: <15607.c221701371@nixpkgs.nixlore.dev>
In-Reply-To: <15607@nixpkgs.nixlore.dev>
References: <15607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15607#issuecomment-221701371
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the "pmap: argument missing" message too, but that doesn't prevent
the program from running. I am able to join calls, microphone works and
webcam too. Isn't it working for you?
On May 25, 2016 4:53 PM, "Graham Christensen" notifications@github.com
wrote:

> Running locally, I get:
> 
> ➜  nixpkgs git:(6eb7a49) ✗ ./result/bin/zoom-us                                                               ~/projects/nixpkgs
> pmap: argument missing
> [CZPClientLogMgr::LogClientEnvironment] [MacAddr: 78:31:C1:BC:8A:DC][client: Linux][OS: NixOS 16.03.759.b10f61b (Emu)][Hardware: CPU Core:8 Frenquency:3.60638 G Memory size:15961MB CPU Brand:Intel(R) Core(TM) i7-4960HQ CPU @ 2.60GHz][Req ID: ]
> Linux Client Version is 2.0.49177.0430
> Graphics Card Info:: 01:00.0 VGA compatible controller: NVIDIA Corporation GK107M [GeForce GT 750M Mac Edition](rev a1)
> pmap: argument missing
> pmap: argument missing
> pmap: argument missing
> 
> and then those last lines repeat forever.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/15607#issuecomment-221687605
