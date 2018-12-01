From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Sat, 01 Dec 2018 20:15:21 +0000
Message-ID: <40706.c443455147@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-443455147
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pulled nixpkgs again and built my environment from master. Building my project with CMake still works and running QtCreator now also works. I don't really know what was broken before, but at least with the current `master` everything works for me.

I filed a PR for getting this fix on Qt 5.6 and 5.9.
