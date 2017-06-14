From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: init at 0.8.2
Date: Wed, 14 Jun 2017 22:38:51 +0000
Message-ID: <26575.c308578061@nixpkgs.nixlore.dev>
In-Reply-To: <26575@nixpkgs.nixlore.dev>
References: <26575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26575#issuecomment-308578061
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ddccontrol used to run mostly (because it generated a huge amount of warnings about not properly supported hardware) fine when I was using the Intel integrated GPU. After switching to an AMD GPU it gives an error such `DDC/CI at /dev/i2c-* is unusable`.
