From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwave: fix VST SDK and Qt plugins
Date: Tue, 24 Mar 2020 07:42:01 +0000
Message-ID: <82380.c603079211@nixpkgs.nixlore.dev>
In-Reply-To: <82380@nixpkgs.nixlore.dev>
References: <82380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82380#issuecomment-603079211
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also added qt5.wrapQtAppsHook into nativeBuildInputs as per #65399 (qt5.mkDerivation is not an option because of multiStdenv.mkDerivation - but hey, now it builds and runs!)

You can do `mkDerivationWith multiStdenv.mkDerivation`
