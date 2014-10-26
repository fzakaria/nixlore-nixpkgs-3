From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmonad_log_applet: add packages
Date: Sun, 26 Oct 2014 23:10:10 +0000
Message-ID: <4641.c60536556@nixpkgs.nixlore.dev>
In-Reply-To: <4641@nixpkgs.nixlore.dev>
References: <4641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4641#issuecomment-60536556
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed using booleans -- for some reason I've thought that this would be "the right thing", but this looks plain stupid now ^^. Also, FYI: patch is needed to fix paths where panel plugins would be stored. I don't think that this could be sent upstream because for "mutable" systems this would be the right way to install.
