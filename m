From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Questions / issues about cross-compiling
Date: Sun, 15 May 2016 11:04:19 +0000
Message-ID: <15461.c219278792@nixpkgs.nixlore.dev>
In-Reply-To: <15461@nixpkgs.nixlore.dev>
References: <15461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15461#issuecomment-219278792
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your last issue, just set `selfNativeBuildInput = true;`

On Sun, May 15, 2016, 3:34 AM Ambroz Bizjak notifications@github.com
wrote:

> An example would be packages that need to have their own native build in
> nativeBuildInputs when cross-compiling, because it uses some of its own
> binaries during the build, which it doesn't know how to build when
> cross-compiling.
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/15461#issuecomment-219277655
