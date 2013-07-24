From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Wed, 24 Jul 2013 06:33:26 +0000
Message-ID: <759.c21466357@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-21466357
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/64
I checked for PLUGIN env vars. The following were set:
- QTWEBKIT_PLUGIN_PATH
- MOZ_PLUGIN_PATH
- STRIGI_PLUGIN_PATH
- GST_PLUGIN_PATH
- ALSA_PLUGIN_DIRS
- QT_PLUGIN_PATH

I have not had the chance to actually check clearing these had any effect.
