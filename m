From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedesktop modules: disable by default
Date: Sun, 02 Sep 2018 12:59:46 +0000
Message-ID: <45920.c417929223@nixpkgs.nixlore.dev>
In-Reply-To: <45920@nixpkgs.nixlore.dev>
References: <45920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45920#issuecomment-417929223
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe they can be disabled by default but auto-enabled if the X server is enabled?

That's exactly the case - `xserver.nix` already (redundantly) enables them. Originally it was for clarity, now it will actually matter.
