From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Sun, 29 Mar 2020 18:48:26 +0000
Message-ID: <83705.c605681881@nixpkgs.nixlore.dev>
In-Reply-To: <83705@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705#issuecomment-605681881
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, I checked if anything using `buildFHSUserEnv` is also using `wrapGAppsHook` - it isn't.
