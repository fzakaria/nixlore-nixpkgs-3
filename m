From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: add patch for CVE-2018-14647
Date: Fri, 28 Dec 2018 11:42:11 +0000
Message-ID: <52996.c450346608@nixpkgs.nixlore.dev>
In-Reply-To: <52996@nixpkgs.nixlore.dev>
References: <52996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52996#issuecomment-450346608
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to add (version of) this patch to all interpreter versions.

python2.7 is the only affected.
- python 3.6.8 (already in unstable) includes https://github.com/python/cpython/commit/f7666e828cc3d5873136473ea36ba2013d624fa1
- python 3.7.2 (already in unstable) includes https://github.com/python/cpython/commit/18b20bad75b4ff0486940fba4ec680e96e70f3a2
