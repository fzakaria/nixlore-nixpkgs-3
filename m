From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Golang] Link src root w/package path prefix in nix-shell
Date: Thu, 14 Mar 2019 01:36:00 +0000
Message-ID: <46553.c472670054@nixpkgs.nixlore.dev>
In-Reply-To: <46553@nixpkgs.nixlore.dev>
References: <46553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46553#issuecomment-472670054
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~@kamilchm I think I have to change this slightly. Instead of `$PWD` I think we should link `src` in case we're `nix-shell`info elsewhere.~ Nevermind :)
