From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Wed, 06 Sep 2017 15:47:03 +0000
Message-ID: <28987.c327526853@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327526853
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dbus configuration file still mentions the user (and also mentions it is not used for user instances), so we really need to create the user unconditionally.
