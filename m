From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: don't search for units in current-system
Date: Thu, 02 Feb 2017 21:03:19 +0000
Message-ID: <22354.c277082881@nixpkgs.nixlore.dev>
In-Reply-To: <22354@nixpkgs.nixlore.dev>
References: <22354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-277082881
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus To avoid installing to environment everything that installs a dbus service. IMHO we want most if not all system services to be installed like that, but this directory was added historically.
