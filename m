From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: /etc/os-release is too large
Date: Tue, 11 Sep 2018 16:12:38 +0000
Message-ID: <46527.c420329982@nixpkgs.nixlore.dev>
In-Reply-To: <46527@nixpkgs.nixlore.dev>
References: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527#issuecomment-420329982
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I also verified that it doesn't make a difference if the `/etc/os-release` file is a regular file or a symlink, same symptoms apply.

I also verified that removing the last three lines from `/etc/os-release` to make it smaller works, just the same way it works with the substitute file `/etc/release`.
