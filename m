From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python: docker: 2.7.0 -> 3.0.0"
Date: Sun, 18 Feb 2018 00:02:49 +0000
Message-ID: <35086.c366480960@nixpkgs.nixlore.dev>
In-Reply-To: <35086@nixpkgs.nixlore.dev>
References: <35086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35086#issuecomment-366480960
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` fails because of `pythonPackages.smart_open` which is broken on master as well.
