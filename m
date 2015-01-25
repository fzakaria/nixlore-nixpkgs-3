From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Merge kde5
Date: Sun, 25 Jan 2015 20:42:11 +0000
Message-ID: <5786.c71392249@nixpkgs.nixlore.dev>
In-Reply-To: <5786@nixpkgs.nixlore.dev>
References: <5786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5786#issuecomment-71392249
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that does it for the KDE Applications update. I also fixed an issue with `xdg-open` invoking the wrong `kfmclient`. There is still some weirdness with `kfmclient`, I suspect because it hasn't been ported yet.
