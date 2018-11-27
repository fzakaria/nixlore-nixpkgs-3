From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkpasswd doesn't cross compile
Date: Tue, 27 Nov 2018 14:47:52 +0000
Message-ID: <51112.c442084427@nixpkgs.nixlore.dev>
In-Reply-To: <51112@nixpkgs.nixlore.dev>
References: <51112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51112#issuecomment-442084427
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has perl as both buildInputs hence the warning: Haven't checkd whether BUILD_PERL and PERL does reference to proper targets.
