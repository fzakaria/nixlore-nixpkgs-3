From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: splitString, fix string comparison, use eqStrings instead
Date: Tue, 18 Feb 2014 13:07:56 +0000
Message-ID: <1774.c35382133@nixpkgs.nixlore.dev>
In-Reply-To: <1774@nixpkgs.nixlore.dev>
References: <1774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1774#issuecomment-35382133
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well then why not use eqString, isn't it more correct in this context?

On Tue, Feb 18, 2014 at 1:33 PM, Eelco Dolstra notifications@github.comwrote:

> Strings can have a "context" (a list of dependencies) that also need to be
> equal for == to return true. For instance, the string ${pkgs.bash}/bin/shwill have the bash package as a dependency.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1774#issuecomment-35379780
> .
