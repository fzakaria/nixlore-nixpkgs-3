From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce service: add noDesktop option
Date: Wed, 27 Apr 2016 22:42:55 +0000
Message-ID: <15024.c215253585@nixpkgs.nixlore.dev>
In-Reply-To: <15024@nixpkgs.nixlore.dev>
References: <15024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15024#issuecomment-215253585
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This creates/edit the `~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-session.xml` config file.

Maybe we could use a similar script to generate the system wide version of this configuration file,
allowing the specification of component enable flag and potential replacement (e.g. alternate wm, desktop, etc).
