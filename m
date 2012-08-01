From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: Merge dbus-library, dbus-tools and dbus-daemon into a single package
Date: Wed, 01 Aug 2012 13:44:43 +0000
Message-ID: <81.c7427631@nixpkgs.nixlore.dev>
In-Reply-To: <81@nixpkgs.nixlore.dev>
References: <81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81#issuecomment-7427631
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are split to prevent a dependency on X11 in applications that require the dbus libraries. So we shouldn't merge them.

In the future we can probably use a single dbus package with multiple outputs to handle this.
