From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-remote-hg: remove dbus, install built docs
Date: Wed, 29 Apr 2015 17:07:33 +0000
Message-ID: <7631.c97506173@nixpkgs.nixlore.dev>
In-Reply-To: <7631@nixpkgs.nixlore.dev>
References: <7631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7631#issuecomment-97506173
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having dbus in this package makes it unable to be built on OSX and other non-linux systems. Removing it does not seem to affect the build in any way.
