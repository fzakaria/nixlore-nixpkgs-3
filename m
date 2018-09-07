From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi: implement `kodiWithPlugins`, add more plugins
Date: Fri, 07 Sep 2018 11:53:32 +0000
Message-ID: <46196.c419416270@nixpkgs.nixlore.dev>
In-Reply-To: <46196@nixpkgs.nixlore.dev>
References: <46196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46196#issuecomment-419416270
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji

Ugh, I see, `pythonPackages.requests` is a mass rebuilt.

I don't want to move this to staging as I rebased this several times already, it touches a lot of kodi stuff and I'm tired of fixing those conflicts.

I removed YATP from here, changes to plugins will go to `staging` after this gets merged to `master`.

@worldofpeace

> Please drop this plugin as it no longer exists.

Ok, will do in that second PR.

This is now became a purely infrastructure PR.
