From: "azdle" <azdle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Sun, 01 Apr 2018 18:16:48 +0000
Message-ID: <34194.c377805898@nixpkgs.nixlore.dev>
In-Reply-To: <34194@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194#issuecomment-377805898
X-GitHub-Login: azdle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schuppentier is there anything required to use this other than adding it to `displayDrivers`? I've been trying to get this to work for a few months now and your fix has solved the segfault issue, but am still not getting anything on my external displays.

My config: https://github.com/azdle/my-nixos-config/blob/master/desktop-configuration.nix#L31
