From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemsettings5, application launcher, krunner (on input) etc. Cannot mix incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Fri, 17 Nov 2017 01:20:43 +0000
Message-ID: <31691.c345116206@nixpkgs.nixlore.dev>
In-Reply-To: <31691@nixpkgs.nixlore.dev>
References: <31691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31691#issuecomment-345116206
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A duplicate of #30551. This is a known deficiency of the current implementation of Qt for Nix. To solve this, make sure that the system profile and the user profile contain the same version of Qt (i.e. upgrade both), or use this workaround: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-343707838
