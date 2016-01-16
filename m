From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 43.0.3 -> 43.0.4
Date: Sat, 16 Jan 2016 06:02:02 +0000
Message-ID: <12205.c172163242@nixpkgs.nixlore.dev>
In-Reply-To: <12205@nixpkgs.nixlore.dev>
References: <12205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12205#issuecomment-172163242
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just my laziness. In NixOS, `MOZ_PLUGIN_PATH` is configured by `nixos/modules/programs/environment.nix`, so that I can use Flash Player without a wrapper.

I will create a wrapped package soon.
