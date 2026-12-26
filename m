From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: fix IME support on linux
Date: Sat, 26 Dec 2026 20:24:21 +0000
Message-ID: <573831.c8102466824@nixpkgs.nixlore.dev>
In-Reply-To: <573831@nixpkgs.nixlore.dev>
References: <573831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573831#issuecomment-8102466824
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopened, I thought this was a fluke but IME support does in fact seem to need this as far as I can tell.
When running in terminal I get `swell-generic-gdk: GTK+ requested but not found`
