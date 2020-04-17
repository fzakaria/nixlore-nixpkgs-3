From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please backport ghc-8.8.3 into release-19.03
Date: Fri, 17 Apr 2020 07:39:47 +0000
Message-ID: <85100.c615094777@nixpkgs.nixlore.dev>
In-Reply-To: <85100@nixpkgs.nixlore.dev>
References: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100#issuecomment-615094777
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout @nh2 thanks for the suggestions

So, it's my first time using stack so I just wanted to create a project with stack new, so I don't have any version declared in my config.

I have acces to NUR and I'll try adding the needed ghcs from there to my overlay, but I don't really get how stack can't find version 8.8.3 when I have 8.8.3 as my global ghc version (installed from the unstable channel)
