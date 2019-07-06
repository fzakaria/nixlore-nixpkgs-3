From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keybase{,-gui}: 3.0.0 -> 4.1.0
Date: Sat, 06 Jul 2019 10:15:12 +0000
Message-ID: <64375.c508914525@nixpkgs.nixlore.dev>
In-Reply-To: <64375@nixpkgs.nixlore.dev>
References: <64375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64375#issuecomment-508914525
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it isn't, see this comment at https://github.com/NixOS/nixpkgs/issues/50999#issuecomment-461852250 and it was also mentioned in https://github.com/NixOS/nixpkgs/issues/64248#issue-463753717

> Additionally, the KBFS nix should point to the new remote, github.com/keybase/client with subPackages = [ "go/kbfs/kbfsfuse" "go/kbfs/kbfsgit/git-remote-keybase" ], and be on the same version as the other packages (4.1.0).
