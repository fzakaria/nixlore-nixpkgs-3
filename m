From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre fails to build (QT incompatibility?)
Date: Mon, 18 May 2015 20:03:22 +0000
Message-ID: <7897.c103193951@nixpkgs.nixlore.dev>
In-Reply-To: <7897@nixpkgs.nixlore.dev>
References: <7897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7897#issuecomment-103193951
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, somehow `libQt5PlatformSupport.a` seems to be missing. I have looked into this yesterday, but without luck so far, but I'll look into this tomorrow again.
