From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 Present windows feature is broken
Date: Sun, 03 Feb 2019 00:10:44 +0000
Message-ID: <44542.c460010846@nixpkgs.nixlore.dev>
In-Reply-To: <44542@nixpkgs.nixlore.dev>
References: <44542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44542#issuecomment-460010846
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as working with them on a configuration interface, here is a link to their open KConfig bugs: https://bugs.kde.org/buglist.cgi?bug_status=__open__&component=general&list_id=1581901&product=frameworks-kconfig

I filed this one: [Configuration files should contain only persistent configuration and not state](https://bugs.kde.org/show_bug.cgi?id=397602)

All the state in the config files (many of which live in the user's home directory) makes it hard to version control them and might make it difficult to generate them from nixos altho I'm not too sure.

@samueldr seems like this could be tagged qt/ke topic - and also seems like it might be addressed and closable, at least in unstable.
