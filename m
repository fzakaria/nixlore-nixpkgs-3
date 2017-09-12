From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Test opening encrypted filesystem with keyfile
Date: Tue, 12 Sep 2017 12:07:56 +0000
Message-ID: <29269.c328832753@nixpkgs.nixlore.dev>
In-Reply-To: <29269@nixpkgs.nixlore.dev>
References: <29269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29269#issuecomment-328832753
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails at the moment due to the issue above, I'll add a PR later with a fix for the issue. But please have a look already, as it is the first time for me working with the test system.

Are the names I used in the tests OK? Is putting the test in installer.nix a good idea (I need to set up the filesystems before the machine boots, and didn't want to duplicate the complex machine setup in installer.nix).
