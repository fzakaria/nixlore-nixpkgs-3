From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/display-managers/ly: module fails to evaluat due to missing `finalConfig.tty`
Date: Tue, 15 Dec 2026 10:07:49 +0000
Message-ID: <602271.c7731135652@nixpkgs.nixlore.dev>
In-Reply-To: <602271@nixpkgs.nixlore.dev>
References: <602271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602271#issuecomment-7731135652
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around it temporarly by setting `services.displayManager.ly.settings.tty = lib.mkDefault 1;` in your `configuration.nix` file
