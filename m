From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add shared-mime-info to pcmanfm-qt
Date: Sat, 28 Mar 2020 20:39:17 +0000
Message-ID: <76901.c605516671@nixpkgs.nixlore.dev>
In-Reply-To: <76901@nixpkgs.nixlore.dev>
References: <76901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76901#issuecomment-605516671
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partly seems to be an upstream issue: https://github.com/lxqt/lxqt/issues/652
`.mp3`s opened with `xdg-open` from the terminal go to VLC, opened from gPodder, they open in Firefox (not permanently, but consistently between reboots). Funnily, all settings/mimeinfo-files I checked point to VLC.
