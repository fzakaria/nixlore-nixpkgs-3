From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beret: Fix build on darwin
Date: Sat, 07 Sep 2013 06:44:19 +0000
Message-ID: <923.c23982819@nixpkgs.nixlore.dev>
In-Reply-To: <923@nixpkgs.nixlore.dev>
References: <923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/923#issuecomment-23982819
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably should split up 2.x and 1.2.x, because they're [incompatible](http://wiki.libsdl.org/MigrationGuide) not only in functionality but also both are released under different licenses.
