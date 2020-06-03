From: "jigpu" <jigpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libwacom udev rules missing
Date: Wed, 03 Jun 2020 15:06:52 +0000
Message-ID: <52490.c638258685@nixpkgs.nixlore.dev>
In-Reply-To: <52490@nixpkgs.nixlore.dev>
References: <52490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52490#issuecomment-638258685
X-GitHub-Login: jigpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar the udev rules are now automatically generated as part of the install process. Can you check if `65-libwacom.conf` gets properly installed as part of the current NixOS package?
