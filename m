From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Mon, 16 Feb 2015 22:17:31 +0000
Message-ID: <6342.c74581012@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74581012
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to master!

(I couldn't build it at master branch due to libsigsegv failure (https://github.com/NixOS/nixpkgs/issues/6028). But `nix-env -f . -qa '*' --meta --xml --drv-path --show-trace >/dev/null` didn't show any errors.)

@ardumont: Thanks for taking all suggestions into account.
