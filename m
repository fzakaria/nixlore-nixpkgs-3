From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let the postfix package to use be customized
Date: Mon, 21 Mar 2016 10:17:36 +0000
Message-ID: <14101.c199211944@nixpkgs.nixlore.dev>
In-Reply-To: <14101@nixpkgs.nixlore.dev>
References: <14101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14101#issuecomment-199211944
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mixed feelings about this PR. It is true that some packages offer this kind of `cfg.package` option and that adding such an option for Postfix, too, is consistent with that practice. On the other hand, the `package` option is genuinely redundant. One can achieve the exact same effect (and more) with the override from https://github.com/NixOS/nixpkgs/issues/14097#issue-142231484. So I wonder: given the fact that the `package` option doesn't add any functionality, why should we have it?
