From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl missing dynamic-linking
Date: Sun, 28 Jun 2015 14:54:54 +0000
Message-ID: <8543.c116288590@nixpkgs.nixlore.dev>
In-Reply-To: <8543@nixpkgs.nixlore.dev>
References: <8543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8543#issuecomment-116288590
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would suffice to pass `--syslibdir=...` to `configure` but that would mean knowing before you build your ultimate path in the nix store. I don't know if it's possible to calculate that ahead of time but I guess probably not.
