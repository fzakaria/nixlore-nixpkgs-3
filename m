From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Wed, 12 Oct 2016 10:18:00 +0000
Message-ID: <19361.c253174747@nixpkgs.nixlore.dev>
In-Reply-To: <19361@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#issuecomment-253174747
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating and garbage collection, pushing fails with an error like `remote: hooks/update: line 3: /nix/store/53skjfhn19djc5mljp6vhr5mjm1gznnj-go1.7-gogs-v0.9.97-bin/bin/gogs: No such file or directory`
As stated in [Gogs' troubleshooting section](https://gogs.io/docs/intro/troubleshooting.html) the admin needs to rewrite all hooks via the admin panel when the Gogs binary path changes. How to deal with this or how do you notify the user?
