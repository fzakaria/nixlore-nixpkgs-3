From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Fri, 31 May 2019 19:33:36 +0000
Message-ID: <29661.c497834538@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497834538
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides, listing all the flags (there are tons of them) available for cling, I namely have these:

-   /imsvc <dir>            Add directory to system include search path, as if part of %INCLUDE%
-   -L <dir>                Add directory to library search path
-   -rtlib=<value>          Compiler runtime library to use

I'm gonna check if using them can help temporarily.
