From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 3.43.16 -> 7.5.7
Date: Mon, 27 Aug 2018 09:52:31 +0000
Message-ID: <42869.c416175997@nixpkgs.nixlore.dev>
In-Reply-To: <42869@nixpkgs.nixlore.dev>
References: <42869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42869#issuecomment-416175997
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction: It doesn't work for me :-)

```
% nix-shell -p heroku                                                                                              :(
these derivations will be built:
  /nix/store/hxg3sh70n762s3jxvp2r2956dfhnxdn7-heroku-7.5.7-modules-7.5.7.drv
  /nix/store/vbmka5djxps0wb5mzkw3w63gs253rca5-heroku-7.5.7.drv
building '/nix/store/hxg3sh70n762s3jxvp2r2956dfhnxdn7-heroku-7.5.7-modules-7.5.7.drv'...
configuring
building
yarn config v1.9.4
success Set "yarn-offline-mirror" to "/nix/store/rvvzns36hs08bkhg2b46p67w2bzqdm4j-offline".
Done in 0.03s.
yarn install v1.9.4
[1/4] Resolving packages...
[2/4] Fetching packages...
error An unexpected error occurred: "EACCES: permission denied, unlink '/nix/store/rvvzns36hs08bkhg2b46p67w2bzqdm4j-offline/semver-5.5.0.tgz'".
info If you think this is a bug, please open a bug report with the information provided in "/build/yarn-error.log".
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
builder for '/nix/store/hxg3sh70n762s3jxvp2r2956dfhnxdn7-heroku-7.5.7-modules-7.5.7.drv' failed with exit code 1
cannot build derivation '/nix/store/vbmka5djxps0wb5mzkw3w63gs253rca5-heroku-7.5.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vbmka5djxps0wb5mzkw3w63gs253rca5-heroku-7.5.7.drv' failed
```
