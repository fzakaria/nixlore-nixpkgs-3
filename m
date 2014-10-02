From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: bump to version 2.4.6
Date: Thu, 02 Oct 2014 18:06:32 +0000
Message-ID: <4371.c57674368@nixpkgs.nixlore.dev>
In-Reply-To: <4371@nixpkgs.nixlore.dev>
References: <4371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4371#issuecomment-57674368
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c gnome-shell-pomodoro uses fetchurl on some github url. IIRC the archives from github are not deterministic when fetched using fetchurl.

Yes, this happens, especially with snapshots (as opposed to releases).

My question was about the build itself.
