From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPlugins not working
Date: Tue, 03 Dec 2019 21:55:59 +0000
Message-ID: <74937.c561374763@nixpkgs.nixlore.dev>
In-Reply-To: <74937@nixpkgs.nixlore.dev>
References: <74937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74937#issuecomment-561374763
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, NixOS isn't going to manage anything under `$HOME`.
What it instead does is set `KODI_HOME` like
```
KODI_HOME='/nix/store/kkhl7163da2mgl81nqk9vjvma0s0gp1b-kodi-with-plugins-18.4/share/kodi
```
in a wrapper script, and this directory has the tree of declared plugins.
