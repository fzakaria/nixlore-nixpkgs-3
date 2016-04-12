From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyxml: darwin compatibility
Date: Tue, 12 Apr 2016 22:18:24 +0000
Message-ID: <14375.c209126425@nixpkgs.nixlore.dev>
In-Reply-To: <14375@nixpkgs.nixlore.dev>
References: <14375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14375#issuecomment-209126425
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to me like this patch should only affect darwin, so I'm inclined to take it.

The travis error is an existing build error in dfhack and so is surely unrelated:
https://hydra.nixos.org/build/34098153/nixlog/2/raw

@acowley are you able to rebuild affected packages yourself (preferably in a sandbox, if that's possible on darwin these days)? That would really lower the bar for merging these patches for a non-darwin user.
