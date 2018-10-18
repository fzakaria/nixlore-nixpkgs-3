From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option broken on lastest ustable
Date: Thu, 18 Oct 2018 13:11:41 +0000
Message-ID: <48655.c431002594@nixpkgs.nixlore.dev>
In-Reply-To: <48655@nixpkgs.nixlore.dev>
References: <48655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48655#issuecomment-431002594
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be a dup of #47722, which is fixed in de93b32f. You don't seem to be on the latest nixos-unstable in fact, try rerunning `sudo nixos-rebuild switch --upgrade`.
