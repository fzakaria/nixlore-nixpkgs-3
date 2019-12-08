From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of gnome2 package set
Date: Sun, 08 Dec 2019 17:22:31 +0000
Message-ID: <39976.c562971594@nixpkgs.nixlore.dev>
In-Reply-To: <39976@nixpkgs.nixlore.dev>
References: <39976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39976#issuecomment-562971594
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know if it's all still needed, but found this

```
./cinnamon-common/default.nix:26:, gnome2
./cinnamon-common/default.nix:80:    gnome2.gtkdoc
./cinnamon-session/default.nix:23:, gnome2
./cinnamon-session/default.nix:58:    gnome2.GConf
```
