From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inotify.max_user_instances default very low for using containers
Date: Mon, 15 Jul 2019 14:49:19 +0000
Message-ID: <36214.c511434384@nixpkgs.nixlore.dev>
In-Reply-To: <36214@nixpkgs.nixlore.dev>
References: <36214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36214#issuecomment-511434384
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other distros like Ubuntu and RedHat set higher limits when needed: https://github.com/moby/moby/issues/1044#issuecomment-37402409

We should do the same and higher the limit for services like docker and nixos-containers, but also document how to fix the issue, for example for JetBrains.
