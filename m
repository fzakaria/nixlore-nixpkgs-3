From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to bind mount on certain hard drives
Date: Mon, 15 Jun 2020 09:06:19 +0000
Message-ID: <67465.c644003713@nixpkgs.nixlore.dev>
In-Reply-To: <67465@nixpkgs.nixlore.dev>
References: <67465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67465#issuecomment-644003713
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, in my case the mount point was `~/.mnt` with permissions `drwxr-xr-x`. The parent directories, including `/home`, have the same permissions (with different ownership).

How to explain that re-partitionning a flash drive seemed to have helped once? (Or maybe not...)
