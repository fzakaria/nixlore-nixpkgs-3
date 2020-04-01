From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 1.9.21 -> 2.0.1
Date: Wed, 01 Apr 2020 12:51:42 +0000
Message-ID: <83790.c607230467@nixpkgs.nixlore.dev>
In-Reply-To: <83790@nixpkgs.nixlore.dev>
References: <83790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83790#issuecomment-607230467
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my delayed response, I was a bit low on time.

Thanks for the testing and feedback :)

The Wayland support is unfortunately degrading, but it should still be usable enough and there where also similar problems in the past - I guess it should be ok for now, but I've opened https://github.com/telegramdesktop/tdesktop/issues/7547 to at least document these regressions.
