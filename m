From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 808 -> 807
Date: Wed, 03 Oct 2018 17:52:16 +0000
Message-ID: <47778.c426733284@nixpkgs.nixlore.dev>
In-Reply-To: <47778@nixpkgs.nixlore.dev>
References: <47778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47778#issuecomment-426733284
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> gcc: error: unrecognized command line option '-mavx'
> ```
> That looks like `j` requires x86, just disable it on aarch64 in that case.
 
They do have a special "raspberry" build, I'll see if that also works on aarch64
