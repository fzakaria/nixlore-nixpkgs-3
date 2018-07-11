From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm electron-packager build to /lib64 location
Date: Wed, 11 Jul 2018 03:15:23 +0000
Message-ID: <43098.c404031617@nixpkgs.nixlore.dev>
In-Reply-To: <43098@nixpkgs.nixlore.dev>
References: <43098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43098#issuecomment-404031617
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i switch to node2nix, it just build the result to /nix/store for linking, 
   but it produce still the /lib64  executable binary .
for this project: https://github.com/geeeeeeeeek/electronic-wechat,
it use scripts/build.sh to produce executable binary, that  turn over to electron-packager to built binary.

i notice nixpkgs contains "electron", but not electron-packager.
