From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Wed, 01 Apr 2020 03:18:33 +0000
Message-ID: <73906.c607003770@nixpkgs.nixlore.dev>
In-Reply-To: <73906@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#issuecomment-607003770
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The greeter has had the new gala code ported over for media keys:
* https://github.com/elementary/greeter/commit/39cba2b462897dbbc10a994e9a8c7c39c4a95178
* https://github.com/elementary/greeter/commit/c24ff5e4aa422592f54928c083e0b060f7607184

And I discovered one last major bug, and opened PRs with fixes:
* https://github.com/elementary/gala/pull/760
* https://github.com/elementary/greeter/pull/423
