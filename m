From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 7.16 -> 7.17
Date: Mon, 11 Nov 2019 09:17:12 +0000
Message-ID: <73197.c552358232@nixpkgs.nixlore.dev>
In-Reply-To: <73197@nixpkgs.nixlore.dev>
References: <73197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73197#issuecomment-552358232
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@womfoo, @jonringer I would like to enable build on darwin, but there is one install error at the end:
```sh
$ nix-build -A gpxsee
...
installing
install flags: SHELL=/nix/store/5ys0r8acw7kx5daia5nshycrw0wwnn1g-bash-4.4-p23/bin/bash install
xcrun: error: missing DEVELOPER_DIR path:
...
```
Just in case, any ideas on how to resolve it? I've tried different suggestions about DEVELOPER_DIR with no luck so far.
