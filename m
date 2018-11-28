From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModemManager.service fails to start on nixos-unstable
Date: Wed, 28 Nov 2018 21:06:21 +0000
Message-ID: <51187.c442604525@nixpkgs.nixlore.dev>
In-Reply-To: <51187@nixpkgs.nixlore.dev>
References: <51187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51187#issuecomment-442604525
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at #11197, this seems to be a configuration issue: ~~ModemManager is not meant to be enabled explicitly.~~ EDIT: ModemManager.service was renamed to modem-manager.service
