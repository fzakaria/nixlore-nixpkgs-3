From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev rules not triggered after activating a config?
Date: Tue, 25 Feb 2025 19:17:34 +0000
Message-ID: <12790.c2683032943@nixpkgs.nixlore.dev>
In-Reply-To: <12790@nixpkgs.nixlore.dev>
References: <12790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12790#issuecomment-2683032943
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case I had to run `udevadm trigger` to actually cause the reloaded rules to come into effect. Is that intended?

This violated the principle of least surprise for me. I'd assumed that udev rules that I changed would actually come into effect upon activation.
