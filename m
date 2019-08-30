From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem starting chromium
Date: Fri, 30 Aug 2019 18:48:27 +0000
Message-ID: <67234.c526709120@nixpkgs.nixlore.dev>
In-Reply-To: <67234@nixpkgs.nixlore.dev>
References: <67234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67234#issuecomment-526709120
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this by running `nix run nixpkgs.chromium -c chromium` on NixOS master.

The error message indicates that this is a problem with grep. Does `grep` work for you elsewhere?

Are you still seeing this? Do you have any relevant system configuration or bashrc/zshrc?

Does `nix-store --verify --check-contents` complain about anything?
