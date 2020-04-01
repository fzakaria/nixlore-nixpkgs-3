From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: hardcode gsettings schemas
Date: Wed, 01 Apr 2020 06:16:07 +0000
Message-ID: <83245.c607056819@nixpkgs.nixlore.dev>
In-Reply-To: <83245@nixpkgs.nixlore.dev>
References: <83245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83245#issuecomment-607056819
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moved the schema initialization from initializer lists inside the constructor, where the auxiliary objects will be unref’d upon leaving the stack frame (thanks to the magic of `g_autoptr`). Not sure if fetching also [FedoraQt/QGnomePlatform@db2afbe](https://github.com/FedoraQt/QGnomePlatform/commit/db2afbed7cdcc63b6d27341bd6920a84e5e00598) is worth it.

Thanks soo much :sparkles:
