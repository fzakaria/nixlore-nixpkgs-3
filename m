From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GNOME Flashback support
Date: Tue, 08 Jan 2019 21:55:26 +0000
Message-ID: <47451.c452466110@nixpkgs.nixlore.dev>
In-Reply-To: <47451@nixpkgs.nixlore.dev>
References: <47451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47451#issuecomment-452466110
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I added `wrapGAppsHook` to the gist. Do you have any thoughts as to how to generalize this to different window managers? Also, should the derivation take the session files from `gnome-flashback` and splice in the given window manager, or should we copy paste them into the derivation?
