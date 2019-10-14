From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk: 12.0.2 -> 13.0.2
Date: Mon, 14 Oct 2019 11:26:55 +0000
Message-ID: <70983.c541622982@nixpkgs.nixlore.dev>
In-Reply-To: <70983@nixpkgs.nixlore.dev>
References: <70983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70983#issuecomment-541622982
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm ... well, correction ... bootstrapping works on `x86_64-linux`, but not on `i686-linux`.  I'd rather not have to drop 32-bit just to achieve a "cleaner" bootstrapping process ... :-/
