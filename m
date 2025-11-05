From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should nixos-rebuild switch --upgrade update all channels?
Date: Wed, 05 Nov 2025 15:04:37 +0000
Message-ID: <44360.c3491741622@nixpkgs.nixlore.dev>
In-Reply-To: <44360@nixpkgs.nixlore.dev>
References: <44360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44360#issuecomment-3491741622
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is always `--upgrade-all` instead of `--upgrade`, that updates all user channels. Changing `--upgrade` to update all channels is probably not going to work since this would be a breaking change.
