From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: switch to 12
Date: Wed, 22 Apr 2020 12:09:25 +0000
Message-ID: <85764.c617739621@nixpkgs.nixlore.dev>
In-Reply-To: <85764@nixpkgs.nixlore.dev>
References: <85764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85764#issuecomment-617739621
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg how do you feel about re-using the packages? Is this safe to do? Right now node12 is handled the same way as node13:

https://github.com/svanderburg/node2nix/blob/master/bin/node2nix.js#L135
