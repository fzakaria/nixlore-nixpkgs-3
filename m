From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc-key-to-qr-code-gif: init at 20180613
Date: Wed, 13 Jun 2018 14:34:37 +0000
Message-ID: <41893.c396959933@nixpkgs.nixlore.dev>
In-Reply-To: <41893@nixpkgs.nixlore.dev>
References: <41893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41893#issuecomment-396959933
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You were right, it was using my local `qrencode`.

The `nix-shell --pure -p asc-key-to-qr-code-gif` failed with `error: undefined variable 'asc-key-to-qr-code-gif' at (string):1:94`, and AFAIK I can't pass a custom `-f`.
