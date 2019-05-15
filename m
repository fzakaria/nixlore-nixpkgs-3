From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: unstable-2019-03-07 -> unstable-2019-05-03
Date: Wed, 15 May 2019 01:44:59 +0000
Message-ID: <61477.c492472228@nixpkgs.nixlore.dev>
In-Reply-To: <61477@nixpkgs.nixlore.dev>
References: <61477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61477#issuecomment-492472228
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lucus16 as someone who has never ran `anbox` before I'm having some issues with it.

When I compile your branch I see `anbox`, `anbox-application-manager` and `list_cpu_features` under the `bin` directory. The `anbox-application-manager` is not executable so I tried the `anbox` executable instead. It launches a window which told me to run this instead: `anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivity`. When I ran that command the window eventually timed out and closed with `[daemon.cpp:61@Run] Application manager service is not running yet`.

Could you let me know how I can properly test this please?
