From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sun, 22 Mar 2015 14:09:16 +0000
Message-ID: <6883.c84612197@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84612197
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the expressions are different. I copied the expression out of `kde4` to make `kdeApps`. I have my system rebuilt now so that there is only one version of `kdelibs` around, and I don't have any theme problems. I'm closing this for now (I've merged the `kdelibs` update for `kde4`), but please re-open it if you continue to have problems.
