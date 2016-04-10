From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra failing to start on 16.03
Date: Sun, 10 Apr 2016 14:55:00 +0000
Message-ID: <14540.c207996171@nixpkgs.nixlore.dev>
In-Reply-To: <14540@nixpkgs.nixlore.dev>
References: <14540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14540#issuecomment-207996171
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to at least fix installation of xpra's `xorg.conf` and fix several paths to point where actually needed. At this point it needs to be pointed at several Xorg modules (`dummy`, `mouse` and `kbd`), so probably its `xorg.conf` needs to be patched. I don't have more time to look at this further now -- someone who actually uses xpra should look at it. My WIP branch is https://github.com/abbradar/nixpkgs/tree/xpra
