From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Sun, 24 Feb 2019 16:52:54 +0000
Message-ID: <55958.c466793816@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466793816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same as stated previously, home-assistant code has been refactored, but config is the same, which means that dependencies are not found.

Adjusting the code for `useComponentPlatform` is on my TODO list. For now, please override the package's `extraPackages`.
