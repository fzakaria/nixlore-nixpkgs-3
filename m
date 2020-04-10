From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Fri, 10 Apr 2020 15:07:14 +0000
Message-ID: <83705.c612070102@nixpkgs.nixlore.dev>
In-Reply-To: <83705@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705#issuecomment-612070102
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Missing schemas also crash riot-desktop(electron), its not oly isolated to ssb-patchwork.

riot-desktop doesn't use this builder at all, and I've already fixed that https://github.com/NixOS/nixpkgs/commit/fe6addbbf717d4977434e81acd7535c3b074e3a3
