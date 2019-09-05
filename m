From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minecraft: Launcher is stuck at "Preparing..."
Date: Thu, 05 Sep 2019 16:33:42 +0000
Message-ID: <68123.c528451663@nixpkgs.nixlore.dev>
In-Reply-To: <68123@nixpkgs.nixlore.dev>
References: <68123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68123#issuecomment-528451663
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The officially provided .deb file includes the icon but I can't find a URL that would point to a fixed version of it (which is available for the general package, but that does not include the icons) - we can't add copyrighted material to the repo or have the build fail because a new version is released and the hash doesn't match anymore, and I would like to not have to pull the AUR repo.
cc @peterix
