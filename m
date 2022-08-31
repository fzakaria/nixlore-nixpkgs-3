From: "camtauxe" <camtauxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 31 Aug 2022 19:04:11 +0000
Message-ID: <73323.c1233315254@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1233315254
X-GitHub-Login: camtauxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shawn8901's solution very nearly worked for me. In my case, Steam wasn't aware of environment variables set through home-manager's `home.sessionVariables` option, but setting `STEAM_EXTRA_COMPAT_TOOLS_PATHS` through NixOS's `environmnet.variables` option did the trick!
