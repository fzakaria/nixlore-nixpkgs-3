From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] environment.noXlibs: disable gnome3 for pinentry
Date: Fri, 28 Jun 2019 16:43:51 +0000
Message-ID: <63896.c506800766@nixpkgs.nixlore.dev>
In-Reply-To: <63896@nixpkgs.nixlore.dev>
References: <63896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63896#issuecomment-506800766
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of f8eec8dc34733db11a0619809c86af6903e267f6 right? Should probably use `cherry-pick -x` for that.

Other than that, I have no opinion on this. I don't know why `pinentry_curses` would depend on gnome3. Why did you CC me?
