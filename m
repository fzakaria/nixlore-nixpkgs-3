From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] frogatto: init at 0.0.2018-12-09
Date: Tue, 01 Jan 2019 22:06:51 +0000
Message-ID: <52989.c450760496@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989#issuecomment-450760496
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last comment for improvement would be that the `data` package and the `engine` aren't exposed in `all-packages.nix`. I think we should do this.

[They are not?](https://github.com/NixOS/nixpkgs/pull/52989/files#diff-036410e9211b4336186fc613f7200b12R20656)

> And if you do that be sure to add meta attributes to the `data` derivation. Also specify that it's just data files in the description.

Ok
