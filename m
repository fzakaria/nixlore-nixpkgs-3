From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Throw error for removed nix-repl attribute
Date: Sun, 26 Aug 2018 01:32:54 +0000
Message-ID: <45636.c416007523@nixpkgs.nixlore.dev>
In-Reply-To: <45636@nixpkgs.nixlore.dev>
References: <45636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45636#issuecomment-416007523
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji nix 1.11 deprecation won't happen for 18.09 https://github.com/NixOS/nixpkgs/pull/37693 and is scheduled for 19.03.

* * *

And I am :+1: for better user experience. Ideally, I would prefer something semantically better than `throw`, but there is none in nixpkgs. In my opinion, simply dropping an attribute is what at my work would be a "help desk call situation", an update that is bound to cause confusion for the end-user.
