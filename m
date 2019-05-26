From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Abstract services.foo.database?
Date: Sun, 26 May 2019 01:37:32 +0000
Message-ID: <62073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62073
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than a few services have a `services.foo.database` option which generally includes a few options like `type`, `host`, `port`, `user`, `password`/`passwordFile`, `socket`, and maybe `createDatabase`/`createLocally`.

Should we abstract this so module writers can take advantage of this and users have a more consistent experience?

cc @flokli @globin @Infinisil @aszlig @florianjacob @Ma27 @etu @danbst @peterhoeg as potentially interested parties

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62073
