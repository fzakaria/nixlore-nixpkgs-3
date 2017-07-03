From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: update patches so that they can be applied to perl 5.22.3
Date: Mon, 03 Jul 2017 13:41:08 +0000
Message-ID: <27042.c312648626@nixpkgs.nixlore.dev>
In-Reply-To: <27042@nixpkgs.nixlore.dev>
References: <27042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27042#issuecomment-312648626
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea what the cpp patch is for, but the other patch is Nix specific in that it helps enforce purity (prevent picking up references to/using stuff outside the Nix store).
