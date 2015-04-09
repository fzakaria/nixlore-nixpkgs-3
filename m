From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New package: lxqt 0.7
Date: Thu, 09 Apr 2015 18:44:28 +0000
Message-ID: <4347.c91324135@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347#issuecomment-91324135
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I would love that too, but I'm really not sure what to do with Qt and the system symlinks.  Patching Qt to properly respect the XDG environment variables would be more work than I see myself finding time for.  Do you know anything about how to sym-link /etc/xdg to /run/current-system/sw/etc/xdg in a way that would be accepted?  If so, the patch to Qt 5's build scripts is simple.
