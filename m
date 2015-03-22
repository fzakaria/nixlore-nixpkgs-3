From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sun, 22 Mar 2015 17:55:39 +0000
Message-ID: <6883.c84667118@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84667118
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course I consider it inappropriate to change the profile path for all KDE4 apps. People have settings in .kde and nobody expects it to be lost. So I would change the kdelibs expression to force the profile path to ~/.kde.

Note: I can't reopen this issue since I didn't close it.
