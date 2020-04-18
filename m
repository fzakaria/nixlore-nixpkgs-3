From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Sat, 18 Apr 2020 07:12:19 +0000
Message-ID: <6860.c615652218@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-615652218
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's really tricky because ALSA_PLUGIN_DIRS is a compiletime constant in alsa-lib. (so the env-var approach won't work) I tried to add a dir for plugins like for the graphics drivers to /run/alsa-plugins.

Meanwhile it is even ALSA_PLUGIN_DIR instead of ALSA_PLUGIN_DIRS (notice the missing plural 'S')
https://github.com/michaelwu/alsa-lib/search?q=ALSA_PLUGIN_DIR
