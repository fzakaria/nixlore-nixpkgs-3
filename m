From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Thu, 21 Apr 2016 12:42:42 +0000
Message-ID: <14866.c212901600@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-212901600
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think so. The header is generated at the moment of cmake call which strictly precedes make -j ...

> On 21 Apr 2016, at 08:39, Vladimír Čunát notifications@github.com wrote:
> 
> That looks like a parallel-make issue – attempting to use the generated header before it gets created.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
