From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dbus modularization
Date: Wed, 27 Mar 2013 14:49:15 +0000
Message-ID: <404.c15527632@nixpkgs.nixlore.dev>
In-Reply-To: <404@nixpkgs.nixlore.dev>
References: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404#issuecomment-15527632
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry, I was out of reach of internet for a few days.)

I don't think there should be any problem applying the dbus split to any of the three branches. Perhaps only some packages using directly the `dbus` might need to use `dbus.libs`.

In fact we have older dbus in other branches currently, but we can update it in x-updates (and backporting should be easy, too).

BTW, what is the expected order of merging into master? First x-updates, or stdenv-updates, or both at once? (perhaps we should have a separate issue/milestone to discuss this)
