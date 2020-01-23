From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rar2fs: init at 1.28.0
Date: Thu, 23 Jan 2020 18:13:10 +0000
Message-ID: <78189.c577802941@nixpkgs.nixlore.dev>
In-Reply-To: <78189@nixpkgs.nixlore.dev>
References: <78189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78189#issuecomment-577802941
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally managed to build it without the unrar source-code, wasn't used to debugging autoconf scripts anymore.. :o :D
Currently testing the rebuilds with `nix-review` but from a quick look at Nixpkgs it should be fine (at least mostly).

@kraem could you test if everything still works as expected?

cc: @ehmry as the `unrar` maintainer
