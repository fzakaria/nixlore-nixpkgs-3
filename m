From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Bluetooth
Date: Thu, 29 Dec 2016 12:16:52 +0000
Message-ID: <13289.c269622350@nixpkgs.nixlore.dev>
In-Reply-To: <13289@nixpkgs.nixlore.dev>
References: <13289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13289#issuecomment-269622350
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MasseGuillaume @jb55 

should we make (in current master) bluez5 a default bluez? 
also when you enable ``hardware.bluetooth`` maybe we should also do ``hardware.pulseaudio.package = pkgs.pulseaudioFull;``?

i can not test this myself, but will be able to soon ... i just ordered [something from kickstarted](https://www.kickstarter.com/projects/inspero/vinci-first-smart-3d-headphones-that-understand-yo)
