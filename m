From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Thu, 06 Sep 2018 16:41:18 +0000
Message-ID: <46162.c419161898@nixpkgs.nixlore.dev>
In-Reply-To: <46162@nixpkgs.nixlore.dev>
References: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162#issuecomment-419161898
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michaelpj you found the culprit :D (reverting #45058 fixes it) I use i3 but it is configured/installed via home-manager so that may have thrown off some assumptions ?
