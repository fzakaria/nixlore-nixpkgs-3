From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5.6 deprecation tracking issue
Date: Sat, 13 Jan 2018 15:12:15 +0000
Message-ID: <33798.c357442358@nixpkgs.nixlore.dev>
In-Reply-To: <33798@nixpkgs.nixlore.dev>
References: <33798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33798#issuecomment-357442358
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because Qt guarantees ABI compatibility, we should be able to re-link unfree packages against Qt 5.9 with patchelf. However, unfree packages should really provide their own Qt; we can run them from a chroot if necessary.
