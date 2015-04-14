From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 16:41:45 +0000
Message-ID: <7272.c92969083@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92969083
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, was able to reproduce it and it only really happens if the argument is passed to an `imports`.
