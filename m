From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Fri, 04 Dec 2015 13:37:50 +0000
Message-ID: <9732.c161970014@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-161970014
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packaging changes I introduced with Qt 5.5 should stop this from happening, i.e. packages will only pick up plugins from their version of Qt. [The Nixpkgs manual](http://nixos.org/nixpkgs/manual/#sec-language-qt) describes how to upgrade packages to Qt 5.5.
