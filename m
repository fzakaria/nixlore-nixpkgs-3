From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 19:15:28 +0000
Message-ID: <5825.c70421145@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70421145
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, what is the point of writing a file called `/etc/rc.local` and have systemd execute that instead of writing the commands into the systemd unit directly? What advantage do we gain by having `/etc/rc.local` symlink to the store instead of executing the script directly from the store?
