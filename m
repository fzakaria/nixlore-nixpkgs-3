From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login with dropbox-cli
Date: Thu, 16 Nov 2017 20:38:26 +0000
Message-ID: <31667.c345055142@nixpkgs.nixlore.dev>
In-Reply-To: <31667@nixpkgs.nixlore.dev>
References: <31667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31667#issuecomment-345055142
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, that would not be possible, because there is no tray icon..

There are two programs named `dropbox`, one provided by package `dropbox-cli` and one provided by package `dropbox`. The former does not work for me either. The latter does work: I get a tray icon and prompted to login. I'm asking, do you see the same thing? In other words, do I need to fix package `dropbox-cli`, or do I need to fix both packages `dropbox` and `dropbox-cli`?
