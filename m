From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open files from gvfs mount
Date: Fri, 01 Feb 2019 13:50:31 +0000
Message-ID: <50254.c459728427@nixpkgs.nixlore.dev>
In-Reply-To: <50254@nixpkgs.nixlore.dev>
References: <50254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50254#issuecomment-459728427
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever I connect to a network share in nautilus, nautilus should create a mount point inside of "/run/user/[UID]/gvfs/". This bug results in the mountpoint not being created. when the mountpoint is missing, only gvfs-aware programs (gedit, totem) can access the network share, and non-gvfs-aware programs (cat, vlc, vscode) cannot.
