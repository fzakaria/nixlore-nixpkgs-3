From: "sebaeg" <sebaeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Fri, 29 Apr 2016 23:06:30 +0000
Message-ID: <12516.c215903961@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-215903961
X-GitHub-Login: sebaeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have the final word on this issue:
1. Every desktop environment already have **defined** its own Display Managers. (Gnome = GDM, KDE4 = KDM, KDE5 = SDDM, etc) so it is obvious that if somebody chooses to use KDE4, he should enable KDM, for example.
2. Thus, the Desktop Managers **already have** choosen Display Manager defaults by upstream. 
3. What is left to be choosen? Well, there are people who do not use desktop environments, only window managers.
4. Thus, we should provide the most barebones Display Manager of all, to be used when people do not use Desktop Environments. Examples: XDM, CDM, nodm, Console TDM
