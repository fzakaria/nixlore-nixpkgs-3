From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unclutter-xfixes does not work on boot
Date: Sat, 04 Mar 2017 17:51:52 +0000
Message-ID: <23491.c284168258@nixpkgs.nixlore.dev>
In-Reply-To: <23491@nixpkgs.nixlore.dev>
References: <23491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23491#issuecomment-284168258
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have to enable it for each user:
```
$ touch $HOME/.config/systemd/user/default.target.wants/unclutter-xfixes
```
