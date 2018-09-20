From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.1.10 -> 10.3.0
Date: Thu, 20 Sep 2018 00:19:36 +0000
Message-ID: <46921.c422999063@nixpkgs.nixlore.dev>
In-Reply-To: <46921@nixpkgs.nixlore.dev>
References: <46921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46921#issuecomment-422999063
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work in progress, will remove "WIP: " from title when ready.

Would like feedback on which of the things to check down below are relevant for a PR like this. Still wrapping my head around Nix* so I'll have to revisit those things when/if needed.

What I have done is `nixos-rebuild test` this branch, and it seems to run as good as the previous version. That said I haven't utilized all the guest tools features, so I can't say for sure that everything works.
