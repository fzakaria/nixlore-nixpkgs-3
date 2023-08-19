From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager cannot save settings anymore
Date: Sat, 19 Aug 2023 21:48:08 +0000
Message-ID: <2448.c1685118080@nixpkgs.nixlore.dev>
In-Reply-To: <2448@nixpkgs.nixlore.dev>
References: <2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2448#issuecomment-1685118080
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepping for `programs.dconf.enable` shows we have a few `programs.FOO.enable` already that enable dconf. I guess we could add one more (`programs.virt-manager.enable`)?
