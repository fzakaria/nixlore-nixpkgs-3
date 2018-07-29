From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual says nixos-install won't prompt for root password if mutableUsers is false, but 18.03.132217 is asking for root password
Date: Sun, 29 Jul 2018 17:41:43 +0000
Message-ID: <39915.c408693487@nixpkgs.nixlore.dev>
In-Reply-To: <39915@nixpkgs.nixlore.dev>
References: <39915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39915#issuecomment-408693487
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `nixos-install --no-root-passwd` as a temporary workaround.
