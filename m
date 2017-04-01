From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution can't load settings/accounts
Date: Sat, 01 Apr 2017 11:06:00 +0000
Message-ID: <24333.c290913292@nixpkgs.nixlore.dev>
In-Reply-To: <24333@nixpkgs.nixlore.dev>
References: <24333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24333#issuecomment-290913292
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I can't seem to get my system back into the state where evolution doesn't work, despite undoing what I thought I did to work around my problem. I get the warning message I quoted above again when I don't have `dconf` in `systemPackages` or in `services.dbus.packages`, but evolution works as expected.
