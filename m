From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gambit and gerbil
Date: Thu, 06 Jul 2017 06:28:42 +0000
Message-ID: <26947.c313307846@nixpkgs.nixlore.dev>
In-Reply-To: <26947@nixpkgs.nixlore.dev>
References: <26947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26947#issuecomment-313307846
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fare I think you should also use the `nativeBuildInputs` attribute https://github.com/NixOS/nixpkgs/issues/19370. See the packaging of `mit-scheme` as an example. More information here: https://github.com/NixOS/nixpkgs/issues/1915.
