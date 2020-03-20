From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-built packages having issues running on fontconfig 2.13 distros
Date: Fri, 20 Mar 2020 09:09:10 +0000
Message-ID: <82983.c601598505@nixpkgs.nixlore.dev>
In-Reply-To: <82983@nixpkgs.nixlore.dev>
References: <82983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82983#issuecomment-601598505
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What IME are you using?

Basically its not the browser/application that handles the input of Chinese characters but the IME (input method editor) you are using.

The IME is configured with `i18n.inputMethod` in `/etc/nixos/configuration.nix`. How is I18N configured in your `configuration.nix`?
