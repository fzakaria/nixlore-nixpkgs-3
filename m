From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sun, 22 Mar 2015 18:02:05 +0000
Message-ID: <6883.c84667598@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84667598
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we just keep with what used to be - .kde for KDE4 and .kde5 for KF5? It worked fine for me. All that needs to be done is to build kdelibs with KDEHOME .kde. Note that with the current master we are using .kde5 for everything, _and_ KDE4 apps have integration problems. So it could be that using the same dir is the wrong thing, no matter if that's .kde or .kde5.
