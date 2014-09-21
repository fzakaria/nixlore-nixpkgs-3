From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update/Improve ati_unfree.
Date: Sun, 21 Sep 2014 13:37:30 +0000
Message-ID: <4185.c56298967@nixpkgs.nixlore.dev>
In-Reply-To: <4185@nixpkgs.nixlore.dev>
References: <4185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4185#issuecomment-56298967
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the old /usr/X11/... symlinks and tested your recent changes but now glxgears and minecraft fails to start. It seems that the symlinks are still important.
