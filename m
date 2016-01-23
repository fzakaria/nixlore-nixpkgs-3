From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popfile: init at 1.1.3
Date: Sat, 23 Jan 2016 19:34:14 +0000
Message-ID: <12436.c174214989@nixpkgs.nixlore.dev>
In-Reply-To: <12436@nixpkgs.nixlore.dev>
References: <12436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12436#issuecomment-174214989
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WRT `POPFILE_ROOT` and `POPFILE_USER`: The wrapper for `popfile.pl` now:
- sets `POPFILE_ROOT` correctly
- sets `POPFILE_USER` by default to `$HOME/.popfile`

Still cleaning things up, but my changes should come through this weekend.
