From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drush: 6.1.0 -> 8.1.16
Date: Tue, 27 Feb 2018 00:08:00 +0000
Message-ID: <35614.c368697222@nixpkgs.nixlore.dev>
In-Reply-To: <35614@nixpkgs.nixlore.dev>
References: <35614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35614#issuecomment-368697222
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks broken to me:

```console
$ /nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16/bin/drush  --help
Unable to load autoload.php. Run composer install to fetch dependencies and write this file (http://docs.drush.org/en/master/install-alternative/). Or if you prefer, use the drush.phar which already has dependencies included (http://docs.drush.org/en/master/install).
```
