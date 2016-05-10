From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usb_modeswitch-data and udev rules missing
Date: Tue, 10 May 2016 21:32:12 +0000
Message-ID: <11647.c218298364@nixpkgs.nixlore.dev>
In-Reply-To: <11647@nixpkgs.nixlore.dev>
References: <11647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11647#issuecomment-218298364
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, interesting. Do you think it's better to do it that way rather than create let's say "modem" service which inject this package to udev.packages?
