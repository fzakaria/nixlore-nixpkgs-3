From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: add support for Pluto, soundcards, and optionally USRP
Date: Wed, 31 Jul 2019 17:55:27 +0000
Message-ID: <65671.c516954565@nixpkgs.nixlore.dev>
In-Reply-To: <65671@nixpkgs.nixlore.dev>
References: <65671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65671#issuecomment-516954565
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please wait a few hours: I want to be sure than libusb1 is actually needed (I added it during the iterations to make it work) but I don't have the SDR right now to test.
I also put libiio in propagatedBuildInputs instead of buildInputs, I'll fix it.
