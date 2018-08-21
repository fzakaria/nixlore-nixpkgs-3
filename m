From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eunomia-font: init at 0.200
Date: Tue, 21 Aug 2018 22:21:38 +0000
Message-ID: <45358.c414840768@nixpkgs.nixlore.dev>
In-Reply-To: <45358@nixpkgs.nixlore.dev>
References: <45358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45358#issuecomment-414840768
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These expressions have a lot of repetitive code. May I suggest to move them all into a common directory and attribute set like `dotcolon-fonts`, and refactor the common code into a `generic` function, like in https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/ansible/default.nix and many similar examples.
