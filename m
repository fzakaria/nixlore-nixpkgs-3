From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Fri, 28 Aug 2020 01:23:34 +0000
Message-ID: <58962.c682272076@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-682272076
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the "/usr/bin/xterm" error, this is the default config value for the terminal program that can be changed in Preferences. I'm not sure how or if we should patch the program to use a different default value.

As for the CTRL+B import it appears to be drawing all windows for me, but I haven't tested it beyond that:
![2020-08-28-081810_868x367_scrot](https://user-images.githubusercontent.com/3696783/91510371-14217000-e907-11ea-8097-7e53ece24eed.png)


I haven't tried to use this program (or one like it) in a long time and am not currently using it, so I don't think I am the best person to add/maintain it. @maxxk Are you interested in becoming maintainer of this package and getting it added?
