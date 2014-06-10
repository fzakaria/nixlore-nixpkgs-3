From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: upower -d reporting 0% battery
Date: Tue, 10 Jun 2014 12:58:37 +0000
Message-ID: <2884.c45609661@nixpkgs.nixlore.dev>
In-Reply-To: <2884@nixpkgs.nixlore.dev>
References: <2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2884#issuecomment-45609661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Anyone else tested upower 0.99 as the default version? They write there are major API changes. I guess successful compilation says little, as the communication would be mostly over dbus, right? E.g. xfce had upower compatibility problems recently (it seems to be dying slowly).
- Commit for this particular problem should be http://cgit.freedesktop.org/upower/commit/?id=22da1a0bc5943b683189418d8b0f766e91b2bdbe. Probably easy to add if we don't switch 0.99 as the default.
