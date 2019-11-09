From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: add patch for CVE-2019-13720
Date: Sat, 09 Nov 2019 09:53:38 +0000
Message-ID: <72794.c552084296@nixpkgs.nixlore.dev>
In-Reply-To: <72794@nixpkgs.nixlore.dev>
References: <72794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72794#issuecomment-552084296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for running nix-review.
These are some other resources I could find, but I'm not sure which should be linked:
https://www.mail-archive.com/qutebrowser@lists.qutebrowser.org/msg00645.html
https://git.archlinux.org/svntogit/packages.git/commit/trunk?h=packages/qt5-webengine&id=3946bcd53cc07b3c56a9ac0409cc748c5fa0ad4c

I think it is critical that we can ship this soon, since it is a remote arbitrary code execution in browsers that some of us use being exploited in the wild. The maintainers or members of the security team can push changes to my branch as they see fit.
