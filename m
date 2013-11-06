From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Wed, 06 Nov 2013 00:15:46 +0000
Message-ID: <1119.c27827081@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27827081
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now :) https://github.com/NixOS/nixpkgs/pull/1177

On Tue, Nov 5, 2013 at 10:52 PM, Bjørn Forsman notifications@github.comwrote:

> @vcunat https://github.com/vcunat: Thanks!
> gnome3.gsettings_desktop_schemas.doCompileSchemas fixed the last schema
> issue!
> 
> But there is yet another thing virt-manager needs to be able to run; the
> "ipaddr" python module (not in nixpkgs):
> 
> 2013-11-05 22:43:13,230 (.virt-manager-wrapped:55): Error starting virt-manager
> Traceback (most recent call last):
> [....]
> ImportError: No module named ipaddr
> 
> Updated branch:
> https://github.com/bjornfor/nixpkgs/tree/virt-manager-version-bump
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27816072
> .
