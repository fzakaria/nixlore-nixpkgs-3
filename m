From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Thu, 02 Apr 2020 19:24:04 +0000
Message-ID: <84072.c608057032@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-608057032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is the memory consumptions for this build still reasonable?
> 
> What is "reasonable"? I wouldn't have noticed unless it had been more than a few GB, you'd need to re-measure for an accurate figure (adding the `--with-lto` configure flag is the only change required).

I would say if it is still build-able on a machine with 4GB it should be fine.
