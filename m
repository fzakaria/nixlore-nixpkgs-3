From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add recurseOnHydra function
Date: Wed, 18 Jul 2018 11:01:42 +0000
Message-ID: <43670.c405893343@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670#issuecomment-405893343
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My concern (beyond it breaking nix-env / ofborg) is now it isn't an easy list of packages which are hidden (oh you want haskell? here. oh, you want r? here.), but a massive list of packages. We haven't suitably solved the discoverability problem with the easy to remember list, and I think we should try to solve that before expanding the list of secret, hidden, hard to find, hard for new users, package list.
