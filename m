From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Sun, 30 May 2021 20:44:57 +0000
Message-ID: <69414.c851058724@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-851058724
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see. I did some research regarding the privilege thing a while ago and I seem to recall that it's not possible to do that, however I have forgotten the exact rationale. One thing I wanted to try out is to work around this by allowing certain operations to certain groups with e.g. polkit, but since I haven't used this before I'm neither sure if that's reliably possible or if that's a good idea.
