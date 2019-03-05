From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update pivy to 0.6.4
Date: Tue, 05 Mar 2019 15:27:08 +0000
Message-ID: <54491.c469723014@nixpkgs.nixlore.dev>
In-Reply-To: <54491@nixpkgs.nixlore.dev>
References: <54491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54491#issuecomment-469723014
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a bit. There has been a lot of activity around the Coin3D code base. Some of Fedoras patches were finally upstreamed and there is an ongoing effort to move to CMake and CPack.

As a result the latest version of ```pivy``` also require an update of ```soqt``` and ```coin``` itself and as the current Coin3D developers seems to have given up on change log and release management all together, there has not been a properly tagged release since 2010 for most of the repositories, this is all is a bit more work intensive.

I started with the process, but there are currently some bugs in the exported CMake target of ```libcoin``` that I will have to fix first, before we can move along to update ```soqt``` and finally ```pivy```. I will keep you posted.
