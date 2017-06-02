From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixup calibre RPATH stuff
Date: Fri, 02 Jun 2017 22:26:35 +0000
Message-ID: <26209.r41896668@nixpkgs.nixlore.dev>
In-Reply-To: <26209@nixpkgs.nixlore.dev>
References: <26209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26209#pullrequestreview-41896668
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@ttuegel This looks like something to improve in https://github.com/NixOS/nixpkgs/blob/53835c93cb4bc1c6228ee04d6788398a8ab36ab4/pkgs/development/libraries/qt-5/qtbase-setup-hook.sh rather than propagating ahd-hoc fixes here.

Any idea why _qtRmTmp is not being called ?

As-is, I would not merge this. The hook should do it himself.
