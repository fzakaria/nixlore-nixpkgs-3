From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox will not install when run
Date: Thu, 01 Feb 2018 02:33:15 +0000
Message-ID: <34370.c362139231@nixpkgs.nixlore.dev>
In-Reply-To: <34370@nixpkgs.nixlore.dev>
References: <34370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34370#issuecomment-362139231
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be nice if `pkgs/build-support/build-fhs-userenv/chroot-user.rb` were changed to mount `users.extraUsers.john.home` to `/home`. Just not sure how to get that value into the script.
