From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arduino: 1.6.0 -> 1.6.7
Date: Sat, 05 Mar 2016 14:35:54 +0000
Message-ID: <13690.c192661270@nixpkgs.nixlore.dev>
In-Reply-To: <13690@nixpkgs.nixlore.dev>
References: <13690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13690#issuecomment-192661270
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge, there is still an error if you wan't to compile a sketch:

`fork/exec /nix/store/ki0kap5g9rb7m85481900y23zph5ha9p-arduino/share/arduino/hardware/tools/avr/bin/avr-g++: no such file or directory`
