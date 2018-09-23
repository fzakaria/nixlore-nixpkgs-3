From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/containers-restart_networking: disable on Hydra
Date: Sun, 23 Sep 2018 08:40:18 +0000
Message-ID: <47183.c423800922@nixpkgs.nixlore.dev>
In-Reply-To: <47183@nixpkgs.nixlore.dev>
References: <47183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47183#issuecomment-423800922
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment on the disabled rstp test seems to imply that any restart of br0 will cause the container to lose connectivity. This seems wrong to me?
