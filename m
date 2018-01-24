From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutegram: Build with qt59
Date: Wed, 24 Jan 2018 10:04:04 +0000
Message-ID: <33823.c360081018@nixpkgs.nixlore.dev>
In-Reply-To: <33823@nixpkgs.nixlore.dev>
References: <33823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33823#issuecomment-360081018
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch you need to install it into your profile because of qt. If you just run it from nix-shell or via `./result/bin` it will not work. See also: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-328349797
