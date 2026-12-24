From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] gnome: 51.1 -> 51.2
Date: Thu, 24 Dec 2026 13:12:33 +0000
Message-ID: <600515.r6496634336@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515#pullrequestreview-6496634336
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For all:

- Built on x86-64-linux
- NEWS looks unproblematic
- Diff LGTM

For epiphany,gnome-boxes,gnome-control-center,gnome-maps,gnome-music,gnome-software,nautilus,loupe:

- Verified basic functionality

For gnome-shell,mutter:

- Ran the desktop for a day, saw no issues

Verified that the nautilus patches are no longer needed.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
