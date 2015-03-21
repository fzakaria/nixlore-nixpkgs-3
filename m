From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 23:22:48 +0000
Message-ID: <6883.c84472006@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84472006
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But, I imagine it should be easy to parametrize kde4 to use a specific kdelibs version. Basically a parameter that overrides the kdelibs version and source URL. We'd still drop kdeApps.kdelibs, but via this override, the correct kdeApps kdelibs version would still be used. Even more, it would also be used for kdeApps dependencies in kde4 (akonadi, ballo). Do you think this is okay?
