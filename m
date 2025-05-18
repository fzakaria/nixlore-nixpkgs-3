From: "ram-on" <ram-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.ssh not working after 19.09 upgrade
Date: Sun, 18 May 2025 08:52:45 +0000
Message-ID: <72048.c2888865472@nixpkgs.nixlore.dev>
In-Reply-To: <72048@nixpkgs.nixlore.dev>
References: <72048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72048#issuecomment-2888865472
X-GitHub-Login: ram-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny boot.initrd.network.ssh.shell is causing this issue.  If that is removed the SSH works perfectly. I guess they have a bug in ssh.shell.
