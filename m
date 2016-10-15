From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synaptics touchpad enabled even though I explicitly configured it not to be
Date: Sat, 15 Oct 2016 18:07:17 +0000
Message-ID: <19560.c254000570@nixpkgs.nixlore.dev>
In-Reply-To: <19560@nixpkgs.nixlore.dev>
References: <19560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19560#issuecomment-254000570
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to add new `inputClassSection` to my config https://github.com/kamilchm/nixos-config/blob/master/configuration.nix#L113:L117 to disable touchpad.
