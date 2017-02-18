From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-dedupe: add new package at the latest git revision.
Date: Sat, 18 Feb 2017 17:51:06 +0000
Message-ID: <22938.c280862537@nixpkgs.nixlore.dev>
In-Reply-To: <22938@nixpkgs.nixlore.dev>
References: <22938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22938#issuecomment-280862537
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the build succeeds and there's nothing about the build procedure itself that would cause the resulting artefact to misbehave, it makes sense to not mark it as broken, imo; any issues would then be upstream issues. That said, for something like this it'd be good if users could trust that it had been verified to actually work (EDIT: whether it should be a hard requirement is another matter, I don't think there's an implied guarantee that any package will work as advertised and it seems unwise to make that promise).
