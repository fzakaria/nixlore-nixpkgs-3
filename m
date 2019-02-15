From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve perl shebang lines by switching to `use lib ...;`
Date: Fri, 15 Feb 2019 17:16:24 +0000
Message-ID: <55786.c464128296@nixpkgs.nixlore.dev>
In-Reply-To: <55786@nixpkgs.nixlore.dev>
References: <55786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55786#issuecomment-464128296
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the merged directory will basically act as an index, the same as what `ldconfig` does for other distro's
rather then searching 20 different places, it checks the merged result, then follows the symlink to one other dir
