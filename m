From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm: 0.16.0 -> 0.17.0 (#15383), backport 16.03
Date: Sun, 22 May 2016 12:06:57 +0000
Message-ID: <15436.c220828902@nixpkgs.nixlore.dev>
In-Reply-To: <15436@nixpkgs.nixlore.dev>
References: <15436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15436#issuecomment-220828902
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheenobu I'd like to reject this as Elm 0.17 breaks backwards compatibility. You can easily use Elm from master for your projects and still use release-16.03 for your system. See https://github.com/domenkozar/kamdanes.si/blob/master/frontend/default.nix#L1

This is according to our NixOS stable policy of doing only minor bumps and security fixes.

Sorry for inconvenience :)
