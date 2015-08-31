From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Make GCC 5.x the default
Date: Mon, 31 Aug 2015 15:59:39 +0000
Message-ID: <8729.c136414965@nixpkgs.nixlore.dev>
In-Reply-To: <8729@nixpkgs.nixlore.dev>
References: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136414965
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got an example of what not dealing with the abi change breaks? I've been
using gcc5 for a while with no issues. Or is this the same as the -std
setting?

On Mon, Aug 31, 2015, 02:32 Eelco Dolstra notifications@github.com wrote:

> Sounds like a good way to mark major desired features of the new release.
> The "blocker" status can always be removed, of course.
> 
> However, before we make GCC 5 the default, we should decide what to do
> about the C++ ABI issue. I would suggest setting _GLIBCXX_USE_CXX11_ABI to
> 0 by default for now to minimize incompatibilities. (I think Fedora 22 did
> this as well.)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136314894.
