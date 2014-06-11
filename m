From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3/nautilus cannot browse smb:// paths
Date: Wed, 11 Jun 2014 21:19:26 +0000
Message-ID: <2880.c45801537@nixpkgs.nixlore.dev>
In-Reply-To: <2880@nixpkgs.nixlore.dev>
References: <2880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2880#issuecomment-45801537
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: It worked. I successfully tested the same change to gnome 3.10 and pushed it to master (since 3.10 is currently the default version).

FYI, while testing gnome 3.12 I tried the screen brightness widget up in the upper right corner. Immediately after moving the slider I got prompted for password (pkexec popup or something). But it would not accept my password and just kept popping up. This popup actually "hogs the whole screen" (it grays out other elements and alt-tab stops working), so I ended up having to restart my machine and went back to gnome 3.10. In gnome 3.10 there is no password prompt when changing screen brightness.
