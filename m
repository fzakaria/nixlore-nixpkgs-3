From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Thu, 15 Mar 2018 09:03:40 +0000
Message-ID: <36903.c373306622@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-373306622
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check out #37082 - my attempt at forcing qmake to use bash instead of `/bin/sh`
