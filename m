From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ltrace does not show function calls to selfmade shared library
Date: Tue, 28 Aug 2018 13:30:21 +0000
Message-ID: <45152.c416584486@nixpkgs.nixlore.dev>
In-Reply-To: <45152@nixpkgs.nixlore.dev>
References: <45152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45152#issuecomment-416584486
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and it appears the disabling of hardening only occurs when using `nix run`, not `nix-shell`? I'll open an issue about that shortly, if nothing else it'd be good to ensure this behavior is intended/expected.
