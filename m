From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk222x: init at 2.22.2
Date: Sat, 06 Oct 2018 01:09:00 +0000
Message-ID: <47949.c427534590@nixpkgs.nixlore.dev>
In-Reply-To: <47949@nixpkgs.nixlore.dev>
References: <47949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47949#issuecomment-427534590
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir yes, it is a verbatim copy with the version & hash changed. Just wanted to get the ball rolling.

It appears that there's a good number of packages depending on `webkitgtk`. What would be the best way to ensure their transition to 2.22.x?

Also, can we take a gradual approach? Add webkitgtk222x first so it is available for things like astroid and then move others to it and once the transition is done, alias webkitgtk222x as webkitgtk?

Any advice is highly appreciated.
