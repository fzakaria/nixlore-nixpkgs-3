From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Sat, 05 Nov 2016 19:20:07 +0000
Message-ID: <19361.c258634665@nixpkgs.nixlore.dev>
In-Reply-To: <19361@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#issuecomment-258634665
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> by default only the update hook containing gogs should by affected, right?

Yes, but I think it's better to update all hooks - for example if a user copies the `post-update.sample` hook.
I added the sed expressions to the module's preStart: https://github.com/NixOS/nixpkgs/pull/19363
