From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Mon, 20 Jan 2020 00:58:52 +0000
Message-ID: <77853.c576068856@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-576068856
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which then is less secure than running that software under a separate user, right? I do not know whether it would be worth it to add options to the module for running under a separate user

do you run every piece of software you use as a separate user? I guess your concern is the author of spotifyd slipping in some code that reads secrets from your user dir? I don't understand the threat model here, its an open source project and I would hope that would be detected.

I'm just trying to get this software to work with pulseaudio out of the box, and would be open to suggestions if someone can get working with a `DynamicUser`
