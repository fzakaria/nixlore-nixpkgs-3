From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-installer: retry setting password on mismatch
Date: Fri, 30 Aug 2019 19:51:11 +0000
Message-ID: <34058.c526727070@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058#issuecomment-526727070
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1:, this adds a lot of code and it's not really necessary since you can just run `nixos-install` again (which should be pretty fast because everything's already there).
