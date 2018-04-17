From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded-7: init at 7-2017-q4
Date: Tue, 17 Apr 2018 15:23:14 +0000
Message-ID: <36767.c382033140@nixpkgs.nixlore.dev>
In-Reply-To: <36767@nixpkgs.nixlore.dev>
References: <36767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36767#issuecomment-382033140
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be able to remove gcc-arm-embedded with new cross compilation stuff (like the AVR stuff in pkgs/development/misc/avr/gcc). Need to confirm that it actually works though.

/cc @Ericson2314
