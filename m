From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev rules not triggered after activating a config?
Date: Wed, 03 Feb 2016 10:32:03 +0000
Message-ID: <12790.c179155377@nixpkgs.nixlore.dev>
In-Reply-To: <12790@nixpkgs.nixlore.dev>
References: <12790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12790#issuecomment-179155377
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udev rules are generated in activationScript, so you have to specify a dependency on it when running `udevadm trigger`
