From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: adjust syntax in patchelf command
Date: Tue, 17 Jul 2018 15:14:34 +0000
Message-ID: <43645.c405618989@nixpkgs.nixlore.dev>
In-Reply-To: <43645@nixpkgs.nixlore.dev>
References: <43645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43645#issuecomment-405618989
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my fault! I didn't realize patchelf wouldn't accept the argument in the first position, which is pretty much expected from CLIs.. I just found out that https://github.com/NixOS/patchelf/pull/123 fixes that, but apparently that isn't used in nixpkgs yet.
