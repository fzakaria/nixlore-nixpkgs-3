From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: validate password hashes
Date: Sat, 20 Jun 2020 17:58:29 +0000
Message-ID: <83171.c647027329@nixpkgs.nixlore.dev>
In-Reply-To: <83171@nixpkgs.nixlore.dev>
References: <83171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83171#issuecomment-647027329
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm so sorry, as I build all my NixOS machines in one eval, I misinterpreted the warnings. They happened not on machines with a `hashedPassword` field, but on those where the password was just set via `users.users.root.password`. But it can't be just that, as just doing that results in no warning. I will further minimize my config and report back!
