From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Tue, 05 May 2020 19:06:56 +0000
Message-ID: <49630.c624248325@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-624248325
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check `nixos/modules/programs/chromium.nix` if your proposed change can be done without recompiling chromium, by writing to some of these files in /etc defined there?

I only shared my personal thoughts of approaches to resolve this, I didn't have a concrete implementation in mind. But e.g. the approach mentioned in https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-622498732 wouldn't require recompiling Chromium (and could be integrated into the `chromium` module if deemed necessary).
