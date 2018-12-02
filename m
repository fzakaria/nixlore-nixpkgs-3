From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Sun, 02 Dec 2018 22:14:46 +0000
Message-ID: <49915.c443547288@nixpkgs.nixlore.dev>
In-Reply-To: <49915@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#issuecomment-443547288
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 02, 2018 at 01:14:55PM -0800, Renaud wrote:

> > @@ -3349,6 +3349,8 @@ with pkgs;
>  
>    hylafaxplus = callPackage ../servers/hylafaxplus { };
>  
> +  hyperscan = callPackage ../development/libraries/hyperscan { };
> 
> This would be better located between `hyena` and `icu58` in the `### DEVELOPMENT / LIBRARIES` section.
> (nitpick)
> 

done.

And rebased on today's master
